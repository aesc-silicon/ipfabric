// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// SpinalHDL blackbox for gpio_apb_Nb.
// Use this class to instantiate the hardened macro in a SpinalHDL design.
//
// The io Bundle hierarchy mirrors the port naming convention of the generated
// Verilog (io_bus_*, io_gpio_pins_*). The clock domain is mapped automatically
// via mapClockDomain.
//
// Example:
//   val gpio = new GpioApb(32)   // elaborates to gpio_apb_32b
//   val gpio = new GpioApb(64)   // elaborates to gpio_apb_64b

import spinal.core._
import spinal.lib._
import spinal.lib.bus.amba3.apb._
import spinal.lib.io.TriStateArray

class GpioApb(width: Int = 32) extends BlackBox {
  override def definitionName = s"gpio_apb_${width}b"

  val io = new Bundle {
    val bus = new Bundle {
      val PADDR     = in  Bits(12 bits)
      val PSEL      = in  Bool()
      val PENABLE   = in  Bool()
      val PREADY    = out Bool()
      val PWRITE    = in  Bool()
      val PWDATA    = in  Bits(32 bits)
      val PRDATA    = out Bits(32 bits)
      val PSLVERROR = out Bool()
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
