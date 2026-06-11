// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// Chisel blackbox for gpio_tl_Nb.
// Use this class to instantiate the hardened macro in a Chisel design.
//
// Port names match the Verilog module exactly. The implicit Chisel clock and
// reset are not used; drive clk and reset explicitly from your clock domain.
//
// Example:
//   val gpio = Module(new GpioTl(32))  // elaborates to gpio_tl_32b
//   val gpio = Module(new GpioTl(64))  // elaborates to gpio_tl_64b

import chisel3._
import chisel3.experimental.ExtModule

class GpioTl(width: Int = 32) extends ExtModule {
  override def desiredName = s"gpio_tl_${width}b"

  val io_bus_a_valid              = IO(Input(Bool()))
  val io_bus_a_ready              = IO(Output(Bool()))
  val io_bus_a_payload_opcode     = IO(Input(UInt(3.W)))
  val io_bus_a_payload_param      = IO(Input(UInt(3.W)))
  val io_bus_a_payload_source     = IO(Input(UInt(4.W)))
  val io_bus_a_payload_address    = IO(Input(UInt(12.W)))
  val io_bus_a_payload_size       = IO(Input(UInt(3.W)))
  val io_bus_a_payload_mask       = IO(Input(UInt(4.W)))
  val io_bus_a_payload_data       = IO(Input(UInt(32.W)))
  val io_bus_a_payload_corrupt    = IO(Input(Bool()))
  val io_bus_d_valid              = IO(Output(Bool()))
  val io_bus_d_ready              = IO(Input(Bool()))
  val io_bus_d_payload_opcode     = IO(Output(UInt(3.W)))
  val io_bus_d_payload_param      = IO(Output(UInt(3.W)))
  val io_bus_d_payload_source     = IO(Output(UInt(4.W)))
  val io_bus_d_payload_size       = IO(Output(UInt(3.W)))
  val io_bus_d_payload_denied     = IO(Output(Bool()))
  val io_bus_d_payload_data       = IO(Output(UInt(32.W)))
  val io_bus_d_payload_corrupt    = IO(Output(Bool()))
  val io_gpio_pins_read           = IO(Input(UInt(width.W)))
  val io_gpio_pins_write          = IO(Output(UInt(width.W)))
  val io_gpio_pins_writeEnable    = IO(Output(UInt(width.W)))
  val io_interrupt                = IO(Output(Bool()))
  val clk                         = IO(Input(Clock()))
  val reset                       = IO(Input(Bool()))
}
