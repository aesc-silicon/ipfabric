// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// Blackbox stub for gpio_apb_Nb.
// Use this file to instantiate the hardened macro in a Verilog design.
// The (* blackbox *) attribute is recognised by Yosys.
//
// Example:
//   gpio_apb #(.WIDTH(32)) u_gpio (...)  // instantiates gpio_apb_32b
//   gpio_apb #(.WIDTH(64)) u_gpio (...)  // instantiates gpio_apb_64b

(* blackbox *)
module gpio_apb #(
  parameter WIDTH = 32
) (
  input  wire [11:0]      io_bus_PADDR,
  input  wire             io_bus_PSEL,
  input  wire             io_bus_PENABLE,
  output wire             io_bus_PREADY,
  input  wire             io_bus_PWRITE,
  input  wire [31:0]      io_bus_PWDATA,
  output wire [31:0]      io_bus_PRDATA,
  output wire             io_bus_PSLVERROR,
  input  wire [WIDTH-1:0] io_gpio_pins_read,
  output wire [WIDTH-1:0] io_gpio_pins_write,
  output wire [WIDTH-1:0] io_gpio_pins_writeEnable,
  output wire             io_interrupt,
  input  wire             clk,
  input  wire             reset
);
endmodule
