// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// Blackbox stub for gpio_wb_Nb.
// Use this file to instantiate the hardened macro in a Verilog design.
// The (* blackbox *) attribute is recognised by Yosys.
//
// Example:
//   gpio_wb #(.WIDTH(32)) u_gpio (...)  // instantiates gpio_wb_32b
//   gpio_wb #(.WIDTH(64)) u_gpio (...)  // instantiates gpio_wb_64b

(* blackbox *)
module gpio_wb #(
  parameter WIDTH = 32
) (
  input  wire             io_bus_CYC,
  input  wire             io_bus_STB,
  output wire             io_bus_ACK,
  input  wire             io_bus_WE,
  input  wire [9:0]       io_bus_ADR,
  output wire [31:0]      io_bus_DAT_MISO,
  input  wire [31:0]      io_bus_DAT_MOSI,
  input  wire [WIDTH-1:0] io_gpio_pins_read,
  output wire [WIDTH-1:0] io_gpio_pins_write,
  output wire [WIDTH-1:0] io_gpio_pins_writeEnable,
  output wire             io_interrupt,
  input  wire             clk,
  input  wire             reset
);
endmodule
