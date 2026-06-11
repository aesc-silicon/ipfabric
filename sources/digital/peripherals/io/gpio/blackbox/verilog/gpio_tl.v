// SPDX-FileCopyrightText: 2026 aesc silicon
// SPDX-License-Identifier: CERN-OHL-W-2.0
//
// Blackbox stub for gpio_tl_Nb.
// Use this file to instantiate the hardened macro in a Verilog design.
// The (* blackbox *) attribute is recognised by Yosys.
//
// Example:
//   gpio_tl #(.WIDTH(32)) u_gpio (...)  // instantiates gpio_tl_32b
//   gpio_tl #(.WIDTH(64)) u_gpio (...)  // instantiates gpio_tl_64b

(* blackbox *)
module gpio_tl #(
  parameter WIDTH = 32
) (
  input  wire             io_bus_a_valid,
  output wire             io_bus_a_ready,
  input  wire [2:0]       io_bus_a_payload_opcode,
  input  wire [2:0]       io_bus_a_payload_param,
  input  wire [3:0]       io_bus_a_payload_source,
  input  wire [11:0]      io_bus_a_payload_address,
  input  wire [2:0]       io_bus_a_payload_size,
  input  wire [3:0]       io_bus_a_payload_mask,
  input  wire [31:0]      io_bus_a_payload_data,
  input  wire             io_bus_a_payload_corrupt,
  output wire             io_bus_d_valid,
  input  wire             io_bus_d_ready,
  output wire [2:0]       io_bus_d_payload_opcode,
  output wire [2:0]       io_bus_d_payload_param,
  output wire [3:0]       io_bus_d_payload_source,
  output wire [2:0]       io_bus_d_payload_size,
  output wire             io_bus_d_payload_denied,
  output wire [31:0]      io_bus_d_payload_data,
  output wire             io_bus_d_payload_corrupt,
  input  wire [WIDTH-1:0] io_gpio_pins_read,
  output wire [WIDTH-1:0] io_gpio_pins_write,
  output wire [WIDTH-1:0] io_gpio_pins_writeEnable,
  output wire             io_interrupt,
  input  wire             clk,
  input  wire             reset
);
endmodule
