// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// Chisel blackbox for gpio_apb_Nb.
// Use this class to instantiate the hardened macro in a Chisel design.
//
// Port names match the Verilog module exactly. The implicit Chisel clock and
// reset are not used; drive clk and reset explicitly from your clock domain.
//
// Example:
//   val gpio = Module(new GpioApb(32))  // elaborates to gpio_apb_32b
//   val gpio = Module(new GpioApb(64))  // elaborates to gpio_apb_64b

import chisel3._
import chisel3.experimental.ExtModule

class GpioApb(width: Int = 32) extends ExtModule {
  override def desiredName = s"gpio_apb_${width}b"

  val io_bus_PADDR             = IO(Input(UInt(12.W)))
  val io_bus_PSEL              = IO(Input(Bool()))
  val io_bus_PENABLE           = IO(Input(Bool()))
  val io_bus_PREADY            = IO(Output(Bool()))
  val io_bus_PWRITE            = IO(Input(Bool()))
  val io_bus_PWDATA            = IO(Input(UInt(32.W)))
  val io_bus_PRDATA            = IO(Output(UInt(32.W)))
  val io_bus_PSLVERROR         = IO(Output(Bool()))
  val io_gpio_pins_read        = IO(Input(UInt(width.W)))
  val io_gpio_pins_write       = IO(Output(UInt(width.W)))
  val io_gpio_pins_writeEnable = IO(Output(UInt(width.W)))
  val io_interrupt             = IO(Output(Bool()))
  val clk                      = IO(Input(Clock()))
  val reset                    = IO(Input(Bool()))
}
