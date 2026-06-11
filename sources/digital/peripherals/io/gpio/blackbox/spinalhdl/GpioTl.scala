// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// SpinalHDL blackbox for gpio_tl_Nb.
// Use this class to instantiate the hardened macro in a SpinalHDL design.
//
// Example:
//   val gpio = new GpioTl(32)   // elaborates to gpio_tl_32b
//   val gpio = new GpioTl(64)   // elaborates to gpio_tl_64b

import spinal.core._
import spinal.lib._

class GpioTl(width: Int = 32) extends BlackBox {
  override def definitionName = s"gpio_tl_${width}b"

  val io = new Bundle {
    val bus = new Bundle {
      val a = new Bundle {
        val valid   = in  Bool()
        val ready   = out Bool()
        val payload = new Bundle {
          val opcode  = in  Bits(3 bits)
          val param   = in  Bits(3 bits)
          val source  = in  Bits(4 bits)
          val address = in  Bits(12 bits)
          val size    = in  Bits(3 bits)
          val mask    = in  Bits(4 bits)
          val data    = in  Bits(32 bits)
          val corrupt = in  Bool()
        }
      }
      val d = new Bundle {
        val valid   = out Bool()
        val ready   = in  Bool()
        val payload = new Bundle {
          val opcode  = out Bits(3 bits)
          val param   = out Bits(3 bits)
          val source  = out Bits(4 bits)
          val size    = out Bits(3 bits)
          val denied  = out Bool()
          val data    = out Bits(32 bits)
          val corrupt = out Bool()
        }
      }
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
