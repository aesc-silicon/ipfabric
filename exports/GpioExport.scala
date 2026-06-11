// SPDX-FileCopyrightText: 2026 aesc silicon
//
// SPDX-License-Identifier: CERN-OHL-W-2.0

package digital.peripherals.io.gpio

import spinal.core._
import spinal.lib._

import nafarr.peripherals.io.gpio.{Apb3Gpio, TileLinkGpio, WishboneGpio, Gpio, GpioCtrl}

object GpioExport {
  def main(args: Array[String]) {
    val ipRoot = System.getenv("IP_ROOT") + "rtl/"
    val parameter32b = GpioCtrl.Parameter(Gpio.Parameter(32), 2)
    val rtlHeader =
      "SPDX-FileCopyrightText: 2026 aesc silicon\n\nSPDX-License-Identifier: CERN-OHL-W-2.0"

    // 32-bit width
    SpinalConfig(
      noRandBoot = false,
      targetDirectory = ipRoot + "verilog",
      rtlHeader = rtlHeader,
      headerWithRepoHash = false,
      netlistFileName = "gpio_apb_32b.v"
    ).generateVerilog {
      val controller = Apb3Gpio(parameter32b)
      controller.setDefinitionName("gpio_apb_32b")
      controller
    }
    SpinalConfig(
      noRandBoot = false,
      targetDirectory = ipRoot + "verilog",
      rtlHeader = rtlHeader,
      headerWithRepoHash = false,
      netlistFileName = "gpio_tl_32b.v"
    ).generateVerilog {
      val controller = TileLinkGpio(parameter32b)
      controller.setDefinitionName("gpio_tl_32b")
      controller
    }
    SpinalConfig(
      noRandBoot = false,
      targetDirectory = ipRoot + "verilog",
      rtlHeader = rtlHeader,
      headerWithRepoHash = false,
      netlistFileName = "gpio_wb_32b.v"
    ).generateVerilog {
      val controller = WishboneGpio(parameter32b)
      controller.setDefinitionName("gpio_wb_32b")
      controller
    }
    SpinalConfig(
      noRandBoot = false,
      targetDirectory = ipRoot + "vhdl",
      rtlHeader = rtlHeader,
      headerWithRepoHash = false,
      netlistFileName = "gpio_apb_32b.vhd"
    ).generateVhdl {
      val controller = Apb3Gpio(parameter32b)
      controller.setDefinitionName("gpio_apb_32b")
      controller
    }
    SpinalConfig(
      noRandBoot = false,
      targetDirectory = ipRoot + "vhdl",
      rtlHeader = rtlHeader,
      headerWithRepoHash = false,
      netlistFileName = "gpio_tl_32b.vhd"
    ).generateVhdl {
      val controller = TileLinkGpio(parameter32b)
      controller.setDefinitionName("gpio_tl_32b")
      controller
    }
    SpinalConfig(
      noRandBoot = false,
      targetDirectory = ipRoot + "vhdl",
      rtlHeader = rtlHeader,
      headerWithRepoHash = false,
      netlistFileName = "gpio_wb_32b.vhd"
    ).generateVhdl {
      val controller = WishboneGpio(parameter32b)
      controller.setDefinitionName("gpio_wb_32b")
      controller
    }
  }
}
