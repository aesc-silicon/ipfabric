// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// Chisel blackbox for gpio_wb_Nb.
// Use this class to instantiate the hardened macro in a Chisel design.
//
// Port names match the Verilog module exactly. The implicit Chisel clock and
// reset are not used; drive clk and reset explicitly from your clock domain.
//
// Example:
//   val gpio = Module(new GpioWb(32))  // elaborates to gpio_wb_32b
//   val gpio = Module(new GpioWb(64))  // elaborates to gpio_wb_64b

import chisel3._
import chisel3.experimental.ExtModule

class GpioWb(width: Int = 32) extends ExtModule {
  override def desiredName = s"gpio_wb_${width}b"

  val io_bus_CYC               = IO(Input(Bool()))
  val io_bus_STB               = IO(Input(Bool()))
  val io_bus_ACK               = IO(Output(Bool()))
  val io_bus_WE                = IO(Input(Bool()))
  val io_bus_ADR               = IO(Input(UInt(10.W)))
  val io_bus_DAT_MISO          = IO(Output(UInt(32.W)))
  val io_bus_DAT_MOSI          = IO(Input(UInt(32.W)))
  val io_gpio_pins_read        = IO(Input(UInt(width.W)))
  val io_gpio_pins_write       = IO(Output(UInt(width.W)))
  val io_gpio_pins_writeEnable = IO(Output(UInt(width.W)))
  val io_interrupt             = IO(Output(Bool()))
  val clk                      = IO(Input(Clock()))
  val reset                    = IO(Input(Bool()))
}
