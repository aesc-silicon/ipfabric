// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// SpinalHDL blackbox for gpio_wb_Nb.
// Use this class to instantiate the hardened macro in a SpinalHDL design.
//
// Example:
//   val gpio = new GpioWb(32)   // elaborates to gpio_wb_32b
//   val gpio = new GpioWb(64)   // elaborates to gpio_wb_64b

import spinal.core._
import spinal.lib._

class GpioWb(width: Int = 32) extends BlackBox {
  override def definitionName = s"gpio_wb_${width}b"

  val io = new Bundle {
    val bus = new Bundle {
      val CYC      = in  Bool()
      val STB      = in  Bool()
      val ACK      = out Bool()
      val WE       = in  Bool()
      val ADR      = in  Bits(10 bits)
      val DAT_MISO = out Bits(32 bits)
      val DAT_MOSI = in  Bits(32 bits)
    }
    val gpio = new Bundle {
      val pins = new Bundle {
        val read        = in  Bits(width bits)
        val write       = out Bits(width bits)
        val writeEnable = out Bits(width bits)
      }
    }
    val interrupt = out Bool()
  }

  mapClockDomain(clock = clockDomain.clock, reset = clockDomain.reset)
}
