-- SPDX-FileCopyrightText: 2026 aesc silicon
-- SPDX-License-Identifier: CERN-OHL-W-2.0
--
-- Blackbox stub for gpio_tl_Nb.
-- Use this component declaration to instantiate the hardened macro in a
-- VHDL design.
--
-- Example:
--   u_gpio : gpio_tl generic map (WIDTH => 32) port map (...);
--   u_gpio : gpio_tl generic map (WIDTH => 64) port map (...);

library ieee;
use ieee.std_logic_1164.all;

entity gpio_tl is
  generic (
    WIDTH : integer := 32
  );
  port (
    io_bus_a_valid              : in  std_logic;
    io_bus_a_ready              : out std_logic;
    io_bus_a_payload_opcode     : in  std_logic_vector(2 downto 0);
    io_bus_a_payload_param      : in  std_logic_vector(2 downto 0);
    io_bus_a_payload_source     : in  std_logic_vector(3 downto 0);
    io_bus_a_payload_address    : in  std_logic_vector(11 downto 0);
    io_bus_a_payload_size       : in  std_logic_vector(2 downto 0);
    io_bus_a_payload_mask       : in  std_logic_vector(3 downto 0);
    io_bus_a_payload_data       : in  std_logic_vector(31 downto 0);
    io_bus_a_payload_corrupt    : in  std_logic;
    io_bus_d_valid              : out std_logic;
    io_bus_d_ready              : in  std_logic;
    io_bus_d_payload_opcode     : out std_logic_vector(2 downto 0);
    io_bus_d_payload_param      : out std_logic_vector(2 downto 0);
    io_bus_d_payload_source     : out std_logic_vector(3 downto 0);
    io_bus_d_payload_size       : out std_logic_vector(2 downto 0);
    io_bus_d_payload_denied     : out std_logic;
    io_bus_d_payload_data       : out std_logic_vector(31 downto 0);
    io_bus_d_payload_corrupt    : out std_logic;
    io_gpio_pins_read           : in  std_logic_vector(WIDTH-1 downto 0);
    io_gpio_pins_write          : out std_logic_vector(WIDTH-1 downto 0);
    io_gpio_pins_writeEnable    : out std_logic_vector(WIDTH-1 downto 0);
    io_interrupt                : out std_logic;
    clk                         : in  std_logic;
    reset                       : in  std_logic
  );
end entity gpio_tl;

-- No architecture: this is a blackbox stub for integration with a
-- hardened macro. Bind the LEF/LIB views during synthesis and place
-- and route.
