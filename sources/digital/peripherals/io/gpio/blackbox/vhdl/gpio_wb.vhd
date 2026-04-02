-- SPDX-FileCopyrightText: 2026 aesc silicon
-- SPDX-License-Identifier: CERN-OHL-W-2.0
--
-- Blackbox stub for gpio_wb_Nb.
-- Use this component declaration to instantiate the hardened macro in a
-- VHDL design.
--
-- Example:
--   u_gpio : gpio_wb generic map (WIDTH => 32) port map (...);
--   u_gpio : gpio_wb generic map (WIDTH => 64) port map (...);

library ieee;
use ieee.std_logic_1164.all;

entity gpio_wb is
  generic (
    WIDTH : integer := 32
  );
  port (
    io_bus_CYC               : in  std_logic;
    io_bus_STB               : in  std_logic;
    io_bus_ACK               : out std_logic;
    io_bus_WE                : in  std_logic;
    io_bus_ADR               : in  std_logic_vector(9 downto 0);
    io_bus_DAT_MISO          : out std_logic_vector(31 downto 0);
    io_bus_DAT_MOSI          : in  std_logic_vector(31 downto 0);
    io_gpio_pins_read        : in  std_logic_vector(WIDTH-1 downto 0);
    io_gpio_pins_write       : out std_logic_vector(WIDTH-1 downto 0);
    io_gpio_pins_writeEnable : out std_logic_vector(WIDTH-1 downto 0);
    io_interrupt             : out std_logic;
    clk                      : in  std_logic;
    reset                    : in  std_logic
  );
end entity gpio_wb;

-- No architecture: this is a blackbox stub for integration with a
-- hardened macro. Bind the LEF/LIB views during synthesis and place
-- and route.
