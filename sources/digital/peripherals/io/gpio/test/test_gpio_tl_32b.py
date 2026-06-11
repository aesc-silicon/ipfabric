# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

"""
Cocotb testbench for gpio_tl_32b.

DUT configuration (matches the generated gpio_tl_32b Verilog):
  - 32 IO pins, readBufferDepth = 1

Note: test_io accesses the internal wire ``ctrl_io_value`` to verify the
input-synchronisation delay.  The simulator must expose internal signals for
this assertion (e.g. Verilator with ``--public-flat-rw``).
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, ClockCycles

# ── Register map ──────────────────────────────────────────────────────────────
STATIC_OFFSET = 0x008   # self-disclosure: banks[31:16] | total_pins[15:0]
REG_OFFSET    = 0x00C   # IO bank 0 base address

# Offsets relative to REG_OFFSET
OFF_INPUT = 0x00
OFF_OUTPUT = 0x04
OFF_DIR = 0x08

OFF_IRQ_HIGH_PEND = 0x0C
OFF_IRQ_HIGH_MASK = 0x10
OFF_IRQ_LOW_PEND  = 0x14
OFF_IRQ_LOW_MASK  = 0x18
OFF_IRQ_RISE_PEND = 0x1C
OFF_IRQ_RISE_MASK = 0x20
OFF_IRQ_FALL_PEND = 0x24
OFF_IRQ_FALL_MASK = 0x28

# Actual number of flip-flop stages in the generated BufferCC.
# SpinalHDL always emits a 2-stage BufferCC regardless of readBufferDepth.
READ_BUFFER_DEPTH = 2

# TileLink opcodes
TL_A_GET              = 4
TL_A_PUT_FULL_DATA    = 0
TL_D_ACCESS_ACK       = 0
TL_D_ACCESS_ACK_DATA  = 1


# ── TileLink master driver ────────────────────────────────────────────────────

class TileLinkDriver:
    """Minimal TileLink UL master driver (single-beat, no burst)."""

    def __init__(self, dut, source=0):
        self._dut = dut
        self._source = source
        dut.io_bus_a_valid.value           = 0
        dut.io_bus_a_payload_opcode.value  = 0
        dut.io_bus_a_payload_param.value   = 0
        dut.io_bus_a_payload_source.value  = 0
        dut.io_bus_a_payload_address.value = 0
        dut.io_bus_a_payload_size.value    = 2  # 4 bytes
        dut.io_bus_a_payload_mask.value    = 0xF
        dut.io_bus_a_payload_data.value    = 0
        dut.io_bus_a_payload_corrupt.value = 0
        dut.io_bus_d_ready.value           = 1

    async def write(self, addr: int, data: int) -> None:
        dut = self._dut
        await RisingEdge(dut.clk)
        dut.io_bus_a_valid.value           = 1
        dut.io_bus_a_payload_opcode.value  = TL_A_PUT_FULL_DATA
        dut.io_bus_a_payload_param.value   = 0
        dut.io_bus_a_payload_source.value  = self._source
        dut.io_bus_a_payload_address.value = addr
        dut.io_bus_a_payload_size.value    = 2  # log2(4) = 2
        dut.io_bus_a_payload_mask.value    = 0xF
        dut.io_bus_a_payload_data.value    = data & 0xFFFF_FFFF
        dut.io_bus_a_payload_corrupt.value = 0
        # Wait for Channel A handshake
        while True:
            await RisingEdge(dut.clk)
            if dut.io_bus_a_ready.value == 1:
                break
        dut.io_bus_a_valid.value = 0
        # Wait for Channel D response
        while True:
            await RisingEdge(dut.clk)
            if dut.io_bus_d_valid.value == 1:
                break

    async def read(self, addr: int) -> int:
        dut = self._dut
        await RisingEdge(dut.clk)
        dut.io_bus_a_valid.value           = 1
        dut.io_bus_a_payload_opcode.value  = TL_A_GET
        dut.io_bus_a_payload_param.value   = 0
        dut.io_bus_a_payload_source.value  = self._source
        dut.io_bus_a_payload_address.value = addr
        dut.io_bus_a_payload_size.value    = 2  # log2(4) = 2
        dut.io_bus_a_payload_mask.value    = 0xF
        dut.io_bus_a_payload_data.value    = 0
        dut.io_bus_a_payload_corrupt.value = 0
        # Wait for Channel A handshake
        while True:
            await RisingEdge(dut.clk)
            if dut.io_bus_a_ready.value == 1:
                break
        dut.io_bus_a_valid.value = 0
        # Wait for Channel D response
        while True:
            await RisingEdge(dut.clk)
            if dut.io_bus_d_valid.value == 1:
                break
        data = int(dut.io_bus_d_payload_data.value)
        return data


# ── Helpers ───────────────────────────────────────────────────────────────────

async def reset_dut(dut) -> None:
    dut.reset.value             = 1
    dut.io_gpio_pins_read.value = 0
    await ClockCycles(dut.clk, 4)
    dut.reset.value = 0
    await ClockCycles(dut.clk, 2)


# ── Tests ─────────────────────────────────────────────────────────────────────

@cocotb.test()
async def test_io(dut):
    """
    Verify IP identification, self-disclosure, input synchronisation, output
    write masking, and direction masking.
    """
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())
    tl = TileLinkDriver(dut)
    await reset_dut(dut)

    # Check clean interrupt state after reset
    await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 0, \
        f"Interrupt pending after reset: {int(dut.io_interrupt.value)}"

    # IP identification header: API=0, length=8, ID=0x0000
    val = await tl.read(0x000)
    assert val == 0x00080000, \
        f"Header register: expected 0x00080000, got 0x{val:08X}"

    # IP identification version: v1.0.0
    val = await tl.read(0x004)
    assert val == 0x01000000, \
        f"Version register: expected 0x01000000, got 0x{val:08X}"

    # Self-disclosure: 1 bank, 32 pins
    val = await tl.read(STATIC_OFFSET)
    assert val == 0x00010020, \
        f"Self-disclosure: expected 0x00010020, got 0x{val:08X}"

    # Input synchronisation: drive all pins high and verify the sync delay.
    dut.io_gpio_pins_read.value = 0xFFFF_FFFF
    for _ in range(READ_BUFFER_DEPTH):
        await FallingEdge(dut.clk)
    assert int(dut.ctrl_io_value.value) == 0x00000000, \
        f"Sync delay: expected 0x00000000 after {READ_BUFFER_DEPTH} cycle(s), " \
        f"got 0x{int(dut.ctrl_io_value.value):08X}"
    await FallingEdge(dut.clk)
    assert int(dut.ctrl_io_value.value) == 0xFFFFFFFF, \
        f"Sync delay: expected 0xFFFFFFFF after sync, " \
        f"got 0x{int(dut.ctrl_io_value.value):08X}"

    # Input register via TileLink
    val = await tl.read(REG_OFFSET + OFF_INPUT)
    assert val == 0xFFFF_FFFF, \
        f"Input register: expected 0xFFFF_FFFF, got 0x{val:08X}"

    # Output register
    await FallingEdge(dut.clk)
    await tl.write(REG_OFFSET + OFF_OUTPUT, 0xFFFF_FFFF)
    await FallingEdge(dut.clk)
    assert int(dut.io_gpio_pins_write.value) == 0xFFFF_FFFF, \
        f"io_gpio_pins_write: expected 0xFFFF_FFFF, got 0x{int(dut.io_gpio_pins_write.value):08X}"
    val = await tl.read(REG_OFFSET + OFF_OUTPUT)
    assert val == 0xFFFF_FFFF, \
        f"Output register readback: expected 0xFFFF_FFFF, got 0x{val:08X}"

    # Direction register
    await FallingEdge(dut.clk)
    await tl.write(REG_OFFSET + OFF_DIR, 0xFFFF_FFFF)
    await FallingEdge(dut.clk)
    assert int(dut.io_gpio_pins_writeEnable.value) == 0xFFFF_FFFF, \
        f"io_gpio_pins_writeEnable: expected 0xFFFF_FFFF, " \
        f"got 0x{int(dut.io_gpio_pins_writeEnable.value):08X}"
    val = await tl.read(REG_OFFSET + OFF_DIR)
    assert val == 0xFFFF_FFFF, \
        f"Direction register readback: expected 0xFFFF_FFFF, got 0x{val:08X}"


@cocotb.test()
async def test_irq(dut):
    """
    Verify all four interrupt channels: high-level, low-level, rising edge,
    falling edge.
    """
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())
    tl = TileLinkDriver(dut)
    await reset_dut(dut)

    await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 0, \
        f"Interrupt pending after reset: {int(dut.io_interrupt.value)}"

    # ── High-level interrupt ──────────────────────────────────────────────────
    await tl.write(REG_OFFSET + OFF_IRQ_HIGH_PEND, 0xFFFF_FFFF)  # clear
    await tl.write(REG_OFFSET + OFF_IRQ_HIGH_MASK, 0xFFFF_FFFF)  # enable
    dut.io_gpio_pins_read.value = 0xFFFF_FFFF
    for i in range(READ_BUFFER_DEPTH + 2):
        assert dut.io_interrupt.value == 0, \
            f"IRQ high: premature interrupt on iteration {i}"
        await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 1, \
        "IRQ high: interrupt did not assert"
    await tl.write(REG_OFFSET + OFF_IRQ_HIGH_MASK, 0x0000_0000)  # disable
    await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 0, \
        "IRQ high: interrupt did not deassert after mask cleared"

    # ── Low-level interrupt ───────────────────────────────────────────────────
    await tl.write(REG_OFFSET + OFF_IRQ_LOW_PEND, 0xFFFF_FFFF)   # clear
    await tl.write(REG_OFFSET + OFF_IRQ_LOW_MASK, 0xFFFF_FFFF)   # enable
    dut.io_gpio_pins_read.value = 0x0000_0000
    for i in range(READ_BUFFER_DEPTH + 2):
        assert dut.io_interrupt.value == 0, \
            f"IRQ low: premature interrupt on iteration {i}"
        await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 1, \
        "IRQ low: interrupt did not assert"
    await tl.write(REG_OFFSET + OFF_IRQ_LOW_MASK, 0x0000_0000)   # disable
    await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 0, \
        "IRQ low: interrupt did not deassert after mask cleared"

    # ── Rising-edge interrupt ─────────────────────────────────────────────────
    await tl.write(REG_OFFSET + OFF_IRQ_RISE_PEND, 0xFFFF_FFFF)  # clear
    await tl.write(REG_OFFSET + OFF_IRQ_RISE_MASK, 0xFFFF_FFFF)  # enable
    dut.io_gpio_pins_read.value = 0x0000_0000
    assert dut.io_interrupt.value == 0, \
        "IRQ rise: interrupt should be 0 before edge"
    await FallingEdge(dut.clk)
    dut.io_gpio_pins_read.value = 0xFFFF_FFFF                     # rising edge
    for i in range(READ_BUFFER_DEPTH + 1):
        assert dut.io_interrupt.value == 0, \
            f"IRQ rise: premature interrupt on iteration {i}"
        await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 1, \
        "IRQ rise: interrupt did not assert"
    await tl.write(REG_OFFSET + OFF_IRQ_RISE_MASK, 0x0000_0000)  # disable
    await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 0, \
        "IRQ rise: interrupt did not deassert after mask cleared"

    # ── Falling-edge interrupt ────────────────────────────────────────────────
    await tl.write(REG_OFFSET + OFF_IRQ_FALL_PEND, 0xFFFF_FFFF)  # clear
    await tl.write(REG_OFFSET + OFF_IRQ_FALL_MASK, 0xFFFF_FFFF)  # enable
    dut.io_gpio_pins_read.value = 0xFFFF_FFFF
    assert dut.io_interrupt.value == 0, \
        "IRQ fall: interrupt should be 0 before edge"
    await FallingEdge(dut.clk)
    dut.io_gpio_pins_read.value = 0x0000_0000                     # falling edge
    for i in range(READ_BUFFER_DEPTH + 1):
        assert dut.io_interrupt.value == 0, \
            f"IRQ fall: premature interrupt on iteration {i}"
        await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 1, \
        "IRQ fall: interrupt did not assert"
    await tl.write(REG_OFFSET + OFF_IRQ_FALL_MASK, 0x0000_0000)  # disable
    await FallingEdge(dut.clk)
    assert dut.io_interrupt.value == 0, \
        "IRQ fall: interrupt did not deassert after mask cleared"
