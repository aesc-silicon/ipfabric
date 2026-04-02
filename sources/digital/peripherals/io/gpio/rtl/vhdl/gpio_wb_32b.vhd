-- Generator : SpinalHDL v1.13.0    git head : d9d72474863badf47d8585d187f3e04ae4749c59
-- Component : gpio_wb_32b
-- SPDX-FileCopyrightText: 2026 aesc silicon
-- 
-- SPDX-License-Identifier: CERN-OHL-W-2.0

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all;

package pkg_enum is
  type Ids is (Gpio,Pio,Pwm,Uart,I2cController,I2cDevice,SpiController,SpiXipController,SpiDevice,AesAccelerator,AesMaskedAccelerator,Reset,Clock);

  function pkg_mux (sel : std_logic; one : Ids; zero : Ids) return Ids;
  function pkg_toStdLogicVector_native (value : Ids) return std_logic_vector;
  function pkg_toIds_native (value : std_logic_vector(3 downto 0)) return Ids;
end pkg_enum;

package body pkg_enum is
  function pkg_mux (sel : std_logic; one : Ids; zero : Ids) return Ids is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_toIds_native (value : std_logic_vector(3 downto 0)) return Ids is
  begin
    case value is
      when "0000" => return Gpio;
      when "0001" => return Pio;
      when "0010" => return Pwm;
      when "0011" => return Uart;
      when "0100" => return I2cController;
      when "0101" => return I2cDevice;
      when "0110" => return SpiController;
      when "0111" => return SpiXipController;
      when "1000" => return SpiDevice;
      when "1001" => return AesAccelerator;
      when "1010" => return AesMaskedAccelerator;
      when "1011" => return Reset;
      when "1100" => return Clock;
      when others => return Gpio;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : Ids) return std_logic_vector is
  begin
    case value is
      when Gpio => return "0000";
      when Pio => return "0001";
      when Pwm => return "0010";
      when Uart => return "0011";
      when I2cController => return "0100";
      when I2cDevice => return "0101";
      when SpiController => return "0110";
      when SpiXipController => return "0111";
      when SpiDevice => return "1000";
      when AesAccelerator => return "1001";
      when AesMaskedAccelerator => return "1010";
      when Reset => return "1011";
      when Clock => return "1100";
      when others => return "0000";
    end case;
  end;
end pkg_enum;


library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

package pkg_scala2hdl is
  function pkg_extract (that : std_logic_vector; bitId : integer) return std_logic;
  function pkg_extract (that : std_logic_vector; base : unsigned; size : integer) return std_logic_vector;
  function pkg_cat (a : std_logic_vector; b : std_logic_vector) return std_logic_vector;
  function pkg_not (value : std_logic_vector) return std_logic_vector;
  function pkg_extract (that : unsigned; bitId : integer) return std_logic;
  function pkg_extract (that : unsigned; base : unsigned; size : integer) return unsigned;
  function pkg_cat (a : unsigned; b : unsigned) return unsigned;
  function pkg_not (value : unsigned) return unsigned;
  function pkg_extract (that : signed; bitId : integer) return std_logic;
  function pkg_extract (that : signed; base : unsigned; size : integer) return signed;
  function pkg_cat (a : signed; b : signed) return signed;
  function pkg_not (value : signed) return signed;

  function pkg_mux (sel : std_logic; one : std_logic; zero : std_logic) return std_logic;
  function pkg_mux (sel : std_logic; one : std_logic_vector; zero : std_logic_vector) return std_logic_vector;
  function pkg_mux (sel : std_logic; one : unsigned; zero : unsigned) return unsigned;
  function pkg_mux (sel : std_logic; one : signed; zero : signed) return signed;

  function pkg_toStdLogic (value : boolean) return std_logic;
  function pkg_toStdLogicVector (value : std_logic) return std_logic_vector;
  function pkg_toUnsigned (value : std_logic) return unsigned;
  function pkg_toSigned (value : std_logic) return signed;
  function pkg_stdLogicVector (lit : std_logic_vector) return std_logic_vector;
  function pkg_unsigned (lit : unsigned) return unsigned;
  function pkg_signed (lit : signed) return signed;

  function pkg_resize (that : std_logic_vector; width : integer) return std_logic_vector;
  function pkg_resize (that : unsigned; width : integer) return unsigned;
  function pkg_resize (that : signed; width : integer) return signed;

  function pkg_extract (that : std_logic_vector; high : integer; low : integer) return std_logic_vector;
  function pkg_extract (that : unsigned; high : integer; low : integer) return unsigned;
  function pkg_extract (that : signed; high : integer; low : integer) return signed;

  function pkg_shiftRight (that : std_logic_vector; size : natural) return std_logic_vector;
  function pkg_shiftRight (that : std_logic_vector; size : unsigned) return std_logic_vector;
  function pkg_shiftLeft (that : std_logic_vector; size : natural) return std_logic_vector;
  function pkg_shiftLeft (that : std_logic_vector; size : unsigned) return std_logic_vector;

  function pkg_shiftRight (that : unsigned; size : natural) return unsigned;
  function pkg_shiftRight (that : unsigned; size : unsigned) return unsigned;
  function pkg_shiftLeft (that : unsigned; size : natural) return unsigned;
  function pkg_shiftLeft (that : unsigned; size : unsigned) return unsigned;

  function pkg_shiftRight (that : signed; size : natural) return signed;
  function pkg_shiftRight (that : signed; size : unsigned) return signed;
  function pkg_shiftLeft (that : signed; size : natural) return signed;
  function pkg_shiftLeft (that : signed; size : unsigned; w : integer) return signed;

  function pkg_rotateLeft (that : std_logic_vector; size : unsigned) return std_logic_vector;

  function pkg_toString (that : std_logic_vector) return string;
  function pkg_toString (that : unsigned) return string;
  function pkg_toString (that : signed) return string;
end  pkg_scala2hdl;

package body pkg_scala2hdl is
  function pkg_extract (that : std_logic_vector; bitId : integer) return std_logic is
    alias temp : std_logic_vector(that'length-1 downto 0) is that;
  begin
    if bitId >= temp'length then
      return 'U';
    end if;
    return temp(bitId);
  end pkg_extract;

  function pkg_extract (that : std_logic_vector; base : unsigned; size : integer) return std_logic_vector is
    alias temp : std_logic_vector(that'length-1 downto 0) is that;    constant elementCount : integer := temp'length - size + 1;
    type tableType is array (0 to elementCount-1) of std_logic_vector(size-1 downto 0);
    variable table : tableType;
  begin
    for i in 0 to elementCount-1 loop
      table(i) := temp(i + size - 1 downto i);
    end loop;
    if base + size >= elementCount then
      return (size-1 downto 0 => 'U');
    end if;
    return table(to_integer(base));
  end pkg_extract;

  function pkg_cat (a : std_logic_vector; b : std_logic_vector) return std_logic_vector is
    variable cat : std_logic_vector(a'length + b'length-1 downto 0);
  begin
    cat := a & b;
    return cat;
  end pkg_cat;

  function pkg_not (value : std_logic_vector) return std_logic_vector is
    variable ret : std_logic_vector(value'length-1 downto 0);
  begin
    ret := not value;
    return ret;
  end pkg_not;

  function pkg_extract (that : unsigned; bitId : integer) return std_logic is
    alias temp : unsigned(that'length-1 downto 0) is that;
  begin
    if bitId >= temp'length then
      return 'U';
    end if;
    return temp(bitId);
  end pkg_extract;

  function pkg_extract (that : unsigned; base : unsigned; size : integer) return unsigned is
    alias temp : unsigned(that'length-1 downto 0) is that;    constant elementCount : integer := temp'length - size + 1;
    type tableType is array (0 to elementCount-1) of unsigned(size-1 downto 0);
    variable table : tableType;
  begin
    for i in 0 to elementCount-1 loop
      table(i) := temp(i + size - 1 downto i);
    end loop;
    if base + size >= elementCount then
      return (size-1 downto 0 => 'U');
    end if;
    return table(to_integer(base));
  end pkg_extract;

  function pkg_cat (a : unsigned; b : unsigned) return unsigned is
    variable cat : unsigned(a'length + b'length-1 downto 0);
  begin
    cat := a & b;
    return cat;
  end pkg_cat;

  function pkg_not (value : unsigned) return unsigned is
    variable ret : unsigned(value'length-1 downto 0);
  begin
    ret := not value;
    return ret;
  end pkg_not;

  function pkg_extract (that : signed; bitId : integer) return std_logic is
    alias temp : signed(that'length-1 downto 0) is that;
  begin
    if bitId >= temp'length then
      return 'U';
    end if;
    return temp(bitId);
  end pkg_extract;

  function pkg_extract (that : signed; base : unsigned; size : integer) return signed is
    alias temp : signed(that'length-1 downto 0) is that;    constant elementCount : integer := temp'length - size + 1;
    type tableType is array (0 to elementCount-1) of signed(size-1 downto 0);
    variable table : tableType;
  begin
    for i in 0 to elementCount-1 loop
      table(i) := temp(i + size - 1 downto i);
    end loop;
    if base + size >= elementCount then
      return (size-1 downto 0 => 'U');
    end if;
    return table(to_integer(base));
  end pkg_extract;

  function pkg_cat (a : signed; b : signed) return signed is
    variable cat : signed(a'length + b'length-1 downto 0);
  begin
    cat := a & b;
    return cat;
  end pkg_cat;

  function pkg_not (value : signed) return signed is
    variable ret : signed(value'length-1 downto 0);
  begin
    ret := not value;
    return ret;
  end pkg_not;


  -- unsigned shifts
  function pkg_shiftRight (that : unsigned; size : natural) return unsigned is
    variable ret : unsigned(that'length-1 downto 0);
  begin
    if size >= that'length then
      return "";
    else
      ret := shift_right(that,size);
      return ret(that'length-1-size downto 0);
    end if;
  end pkg_shiftRight;

  function pkg_shiftRight (that : unsigned; size : unsigned) return unsigned is
    variable ret : unsigned(that'length-1 downto 0);
  begin
    ret := shift_right(that,to_integer(size));
    return ret;
  end pkg_shiftRight;

  function pkg_shiftLeft (that : unsigned; size : natural) return unsigned is
  begin
    return shift_left(resize(that,that'length + size),size);
  end pkg_shiftLeft;

  function pkg_shiftLeft (that : unsigned; size : unsigned) return unsigned is
  begin
    return shift_left(resize(that,that'length + 2**size'length - 1),to_integer(size));
  end pkg_shiftLeft;

  -- std_logic_vector shifts
  function pkg_shiftRight (that : std_logic_vector; size : natural) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftRight(unsigned(that),size));
  end pkg_shiftRight;

  function pkg_shiftRight (that : std_logic_vector; size : unsigned) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftRight(unsigned(that),size));
  end pkg_shiftRight;

  function pkg_shiftLeft (that : std_logic_vector; size : natural) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftLeft(unsigned(that),size));
  end pkg_shiftLeft;

  function pkg_shiftLeft (that : std_logic_vector; size : unsigned) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftLeft(unsigned(that),size));
  end pkg_shiftLeft;

  -- signed shifts
  function pkg_shiftRight (that : signed; size : natural) return signed is
  begin
    return signed(pkg_shiftRight(unsigned(that),size));
  end pkg_shiftRight;

  function pkg_shiftRight (that : signed; size : unsigned) return signed is
  begin
    return shift_right(that,to_integer(size));
  end pkg_shiftRight;

  function pkg_shiftLeft (that : signed; size : natural) return signed is
  begin
    return signed(pkg_shiftLeft(unsigned(that),size));
  end pkg_shiftLeft;

  function pkg_shiftLeft (that : signed; size : unsigned; w : integer) return signed is
  begin
    return shift_left(resize(that,w),to_integer(size));
  end pkg_shiftLeft;

  function pkg_rotateLeft (that : std_logic_vector; size : unsigned) return std_logic_vector is
  begin
    return std_logic_vector(rotate_left(unsigned(that),to_integer(size)));
  end pkg_rotateLeft;

  function pkg_extract (that : std_logic_vector; high : integer; low : integer) return std_logic_vector is
    alias temp : std_logic_vector(that'length-1 downto 0) is that;
  begin
    return temp(high downto low);
  end pkg_extract;

  function pkg_extract (that : unsigned; high : integer; low : integer) return unsigned is
    alias temp : unsigned(that'length-1 downto 0) is that;
  begin
    return temp(high downto low);
  end pkg_extract;

  function pkg_extract (that : signed; high : integer; low : integer) return signed is
    alias temp : signed(that'length-1 downto 0) is that;
  begin
    return temp(high downto low);
  end pkg_extract;

  function pkg_mux (sel : std_logic; one : std_logic; zero : std_logic) return std_logic is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_mux (sel : std_logic; one : std_logic_vector; zero : std_logic_vector) return std_logic_vector is
    variable ret : std_logic_vector(zero'range);
  begin
    if sel = '1' then
      ret := one;
    else
      ret := zero;
    end if;
    return ret;
  end pkg_mux;

  function pkg_mux (sel : std_logic; one : unsigned; zero : unsigned) return unsigned is
    variable ret : unsigned(zero'range);
  begin
    if sel = '1' then
      ret := one;
    else
      ret := zero;
    end if;
    return ret;
  end pkg_mux;

  function pkg_mux (sel : std_logic; one : signed; zero : signed) return signed is
    variable ret : signed(zero'range);
  begin
    if sel = '1' then
      ret := one;
    else
      ret := zero;
    end if;
    return ret;
  end pkg_mux;

  function pkg_toStdLogic (value : boolean) return std_logic is
  begin
    if value = true then
      return '1';
    else
      return '0';
    end if;
  end pkg_toStdLogic;

  function pkg_toStdLogicVector (value : std_logic) return std_logic_vector is
    variable ret : std_logic_vector(0 downto 0);
  begin
    ret(0) := value;
    return ret;
  end pkg_toStdLogicVector;

  function pkg_toUnsigned (value : std_logic) return unsigned is
    variable ret : unsigned(0 downto 0);
  begin
    ret(0) := value;
    return ret;
  end pkg_toUnsigned;

  function pkg_toSigned (value : std_logic) return signed is
    variable ret : signed(0 downto 0);
  begin
    ret(0) := value;
    return ret;
  end pkg_toSigned;

  function pkg_stdLogicVector (lit : std_logic_vector) return std_logic_vector is
    alias ret : std_logic_vector(lit'length-1 downto 0) is lit;
  begin
    return std_logic_vector(ret);
  end pkg_stdLogicVector;

  function pkg_unsigned (lit : unsigned) return unsigned is
    alias ret : unsigned(lit'length-1 downto 0) is lit;
  begin
    return unsigned(ret);
  end pkg_unsigned;

  function pkg_signed (lit : signed) return signed is
    alias ret : signed(lit'length-1 downto 0) is lit;
  begin
    return signed(ret);
  end pkg_signed;

  function pkg_resize (that : std_logic_vector; width : integer) return std_logic_vector is
  begin
    return std_logic_vector(resize(unsigned(that),width));
  end pkg_resize;

  function pkg_resize (that : unsigned; width : integer) return unsigned is
    variable ret : unsigned(width-1 downto 0);
  begin
    if that'length = 0 then
       ret := (others => '0');
    else
       ret := resize(that,width);
    end if;
    return ret;
  end pkg_resize;
  function pkg_resize (that : signed; width : integer) return signed is
    alias temp : signed(that'length-1 downto 0) is that;
    variable ret : signed(width-1 downto 0);
  begin
    if temp'length = 0 then
       ret := (others => '0');
    elsif temp'length >= width then
       ret := temp(width-1 downto 0);
    else
       ret := resize(temp,width);
    end if;
    return ret;
  end pkg_resize;

  function pkg_toString (that : std_logic_vector) return string is
    variable ret : string((that'length-1)/4 downto 0);
    constant chars : string := "0123456789abcdef";
    variable left : natural;
  begin
    for i in ret'range loop
      left := i*4+3;
      if left > that'left then
        left := that'left;
      end if;
      ret(i) := chars(to_integer(unsigned(that(left downto i*4)))+1);
    end loop;
    return "x" & '"' & ret & '"';
  end pkg_toString;
  function pkg_toString (that : unsigned) return string is
  begin
    if that > 0 then
      return pkg_toString(that / 10) & integer'image(to_integer(that mod 10));
    else
      return "";
    end if;
  end pkg_toString;
  function pkg_toString (that : signed) return string is
  begin
    if that < 0 then
      return "-" & pkg_toString(0 - pkg_resize(that, that'length + 1));
    elsif that > 0 then
      return pkg_toString(that / 10) & integer'image(to_integer(that mod 10));
    else
      return "";
    end if;
  end pkg_toString;
end pkg_scala2hdl;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity BufferCC is
  port(
    io_dataIn : in std_logic_vector(31 downto 0);
    io_dataOut : out std_logic_vector(31 downto 0);
    clk : in std_logic;
    reset : in std_logic
  );

end BufferCC;

architecture arch of BufferCC is
  attribute async_reg : string;

  signal buffers_0 : std_logic_vector(31 downto 0);
  attribute async_reg of buffers_0 : signal is "true";
  signal buffers_1 : std_logic_vector(31 downto 0);
  attribute async_reg of buffers_1 : signal is "true";
begin
  io_dataOut <= buffers_1;
  process(clk)
  begin
    if rising_edge(clk) then
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity GpioCtrl is
  port(
    io_gpio_pins_read : in std_logic_vector(31 downto 0);
    io_gpio_pins_write : out std_logic_vector(31 downto 0);
    io_gpio_pins_writeEnable : out std_logic_vector(31 downto 0);
    io_config_write : in std_logic_vector(31 downto 0);
    io_config_direction : in std_logic_vector(31 downto 0);
    io_value : out std_logic_vector(31 downto 0);
    io_interrupt : out std_logic;
    io_irqHigh_valid : out std_logic_vector(31 downto 0);
    io_irqHigh_pending : in std_logic_vector(31 downto 0);
    io_irqLow_valid : out std_logic_vector(31 downto 0);
    io_irqLow_pending : in std_logic_vector(31 downto 0);
    io_irqRise_valid : out std_logic_vector(31 downto 0);
    io_irqRise_pending : in std_logic_vector(31 downto 0);
    io_irqFall_valid : out std_logic_vector(31 downto 0);
    io_irqFall_pending : in std_logic_vector(31 downto 0);
    clk : in std_logic;
    reset : in std_logic
  );
  attribute keep_hierarchy : string;

end GpioCtrl;

architecture arch of GpioCtrl is
  signal io_value_read_buffer : std_logic_vector(31 downto 0);
  signal io_gpio_pins_read_buffercc_io_dataOut : std_logic_vector(31 downto 0);

  signal synchronized : std_logic_vector(31 downto 0);
  signal last : std_logic_vector(31 downto 0);
  attribute keep_hierarchy of io_gpio_pins_read_buffercc : label is "TRUE";
begin
  io_value <= io_value_read_buffer;
  io_gpio_pins_read_buffercc : entity work.BufferCC
    port map ( 
      io_dataIn => io_gpio_pins_read,
      io_dataOut => io_gpio_pins_read_buffercc_io_dataOut,
      clk => clk,
      reset => reset 
    );
  io_value_read_buffer <= io_gpio_pins_read_buffercc_io_dataOut;
  synchronized <= io_value_read_buffer;
  io_gpio_pins_write <= io_config_write;
  io_gpio_pins_writeEnable <= io_config_direction;
  io_irqHigh_valid <= synchronized;
  io_irqLow_valid <= pkg_not(synchronized);
  io_irqRise_valid <= (synchronized and pkg_not(last));
  io_irqFall_valid <= (pkg_not(synchronized) and last);
  io_interrupt <= pkg_toStdLogic((((io_irqHigh_pending or io_irqLow_pending) or io_irqRise_pending) or io_irqFall_pending) /= pkg_stdLogicVector("00000000000000000000000000000000"));
  process(clk)
  begin
    if rising_edge(clk) then
      last <= synchronized;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity IpIdentificationCtrl is
  port(
    io_header : out std_logic_vector(31 downto 0);
    io_version : out std_logic_vector(31 downto 0);
    clk : in std_logic;
    reset : in std_logic
  );

end IpIdentificationCtrl;

architecture arch of IpIdentificationCtrl is

  signal header : std_logic_vector(31 downto 0);
  signal version : std_logic_vector(31 downto 0);
begin
  header <= pkg_cat(pkg_cat(pkg_stdLogicVector("00000000"),pkg_stdLogicVector("00001000")),pkg_resize(pkg_toStdLogicVector_native(pkg_enum.Gpio),16));
  version <= pkg_cat(pkg_cat(pkg_stdLogicVector("00000001"),pkg_stdLogicVector("00000000")),pkg_stdLogicVector("0000000000000000"));
  io_header <= header;
  io_version <= version;
end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity InterruptCtrl is
  port(
    io_inputs : in std_logic_vector(31 downto 0);
    io_clears : in std_logic_vector(31 downto 0);
    io_masks : in std_logic_vector(31 downto 0);
    io_pendings : out std_logic_vector(31 downto 0);
    clk : in std_logic;
    reset : in std_logic
  );

end InterruptCtrl;

architecture arch of InterruptCtrl is

  signal pendings : std_logic_vector(31 downto 0);
begin
  io_pendings <= (pendings and io_masks);
  process(clk, reset)
  begin
    if reset = '1' then
      pendings <= pkg_stdLogicVector("00000000000000000000000000000000");
    elsif rising_edge(clk) then
      pendings <= ((pendings and pkg_not(io_clears)) or io_inputs);
    end if;
  end process;

end arch;


--InterruptCtrl_1 replaced by InterruptCtrl


--InterruptCtrl_2 replaced by InterruptCtrl


--InterruptCtrl_3 replaced by InterruptCtrl

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity gpio_wb_32b is
  port(
    io_bus_CYC : in std_logic;
    io_bus_STB : in std_logic;
    io_bus_ACK : out std_logic;
    io_bus_WE : in std_logic;
    io_bus_ADR : in unsigned(9 downto 0);
    io_bus_DAT_MISO : out std_logic_vector(31 downto 0);
    io_bus_DAT_MOSI : in std_logic_vector(31 downto 0);
    io_gpio_pins_read : in std_logic_vector(31 downto 0);
    io_gpio_pins_write : out std_logic_vector(31 downto 0);
    io_gpio_pins_writeEnable : out std_logic_vector(31 downto 0);
    io_interrupt : out std_logic;
    clk : in std_logic;
    reset : in std_logic
  );

end gpio_wb_32b;

architecture arch of gpio_wb_32b is
  signal ctrl_io_config_write : std_logic_vector(31 downto 0);
  signal ctrl_io_config_direction : std_logic_vector(31 downto 0);
  signal ctrl_io_irqHigh_pending : std_logic_vector(31 downto 0);
  signal ctrl_io_irqLow_pending : std_logic_vector(31 downto 0);
  signal ctrl_io_irqRise_pending : std_logic_vector(31 downto 0);
  signal ctrl_io_irqFall_pending : std_logic_vector(31 downto 0);
  signal interruptCtrl_4_io_inputs : std_logic_vector(31 downto 0);
  signal interruptCtrl_4_io_clears : std_logic_vector(31 downto 0);
  signal interruptCtrl_5_io_inputs : std_logic_vector(31 downto 0);
  signal interruptCtrl_5_io_clears : std_logic_vector(31 downto 0);
  signal interruptCtrl_6_io_inputs : std_logic_vector(31 downto 0);
  signal interruptCtrl_6_io_clears : std_logic_vector(31 downto 0);
  signal interruptCtrl_7_io_inputs : std_logic_vector(31 downto 0);
  signal interruptCtrl_7_io_clears : std_logic_vector(31 downto 0);
  signal io_bus_ACK_read_buffer : std_logic;
  signal ctrl_io_gpio_pins_write : std_logic_vector(31 downto 0);
  signal ctrl_io_gpio_pins_writeEnable : std_logic_vector(31 downto 0);
  signal ctrl_io_value : std_logic_vector(31 downto 0);
  signal ctrl_io_interrupt : std_logic;
  signal ctrl_io_irqHigh_valid : std_logic_vector(31 downto 0);
  signal ctrl_io_irqLow_valid : std_logic_vector(31 downto 0);
  signal ctrl_io_irqRise_valid : std_logic_vector(31 downto 0);
  signal ctrl_io_irqFall_valid : std_logic_vector(31 downto 0);
  signal mapper_idCtrl_io_header : std_logic_vector(31 downto 0);
  signal mapper_idCtrl_io_version : std_logic_vector(31 downto 0);
  signal interruptCtrl_4_io_pendings : std_logic_vector(31 downto 0);
  signal interruptCtrl_5_io_pendings : std_logic_vector(31 downto 0);
  signal interruptCtrl_6_io_pendings : std_logic_vector(31 downto 0);
  signal interruptCtrl_7_io_pendings : std_logic_vector(31 downto 0);
  signal zz_2 : unsigned(11 downto 0);

  signal zz_1 : std_logic;
  signal zz_io_bus_ACK : std_logic;
  signal io_masks_driver : std_logic_vector(31 downto 0);
  signal io_masks_driver_1 : std_logic_vector(31 downto 0);
  signal io_masks_driver_2 : std_logic_vector(31 downto 0);
  signal io_masks_driver_3 : std_logic_vector(31 downto 0);
  signal zz_io_bus_DAT_MISO : std_logic;
  signal zz_io_bus_DAT_MISO_1 : std_logic;
  signal zz_io_bus_DAT_MISO_2 : std_logic;
  signal zz_io_bus_DAT_MISO_3 : std_logic;
  signal zz_io_bus_DAT_MISO_4 : std_logic;
  signal zz_io_bus_DAT_MISO_5 : std_logic;
  signal zz_io_bus_DAT_MISO_6 : std_logic;
  signal zz_io_bus_DAT_MISO_7 : std_logic;
  signal zz_io_bus_DAT_MISO_8 : std_logic;
  signal zz_io_bus_DAT_MISO_9 : std_logic;
  signal zz_io_bus_DAT_MISO_10 : std_logic;
  signal zz_io_bus_DAT_MISO_11 : std_logic;
  signal zz_io_bus_DAT_MISO_12 : std_logic;
  signal zz_io_bus_DAT_MISO_13 : std_logic;
  signal zz_io_bus_DAT_MISO_14 : std_logic;
  signal zz_io_bus_DAT_MISO_15 : std_logic;
  signal zz_io_bus_DAT_MISO_16 : std_logic;
  signal zz_io_bus_DAT_MISO_17 : std_logic;
  signal zz_io_bus_DAT_MISO_18 : std_logic;
  signal zz_io_bus_DAT_MISO_19 : std_logic;
  signal zz_io_bus_DAT_MISO_20 : std_logic;
  signal zz_io_bus_DAT_MISO_21 : std_logic;
  signal zz_io_bus_DAT_MISO_22 : std_logic;
  signal zz_io_bus_DAT_MISO_23 : std_logic;
  signal zz_io_bus_DAT_MISO_24 : std_logic;
  signal zz_io_bus_DAT_MISO_25 : std_logic;
  signal zz_io_bus_DAT_MISO_26 : std_logic;
  signal zz_io_bus_DAT_MISO_27 : std_logic;
  signal zz_io_bus_DAT_MISO_28 : std_logic;
  signal zz_io_bus_DAT_MISO_29 : std_logic;
  signal zz_io_bus_DAT_MISO_30 : std_logic;
  signal zz_io_bus_DAT_MISO_31 : std_logic;
  signal zz_io_bus_DAT_MISO_32 : std_logic;
  signal zz_io_bus_DAT_MISO_33 : std_logic;
  signal zz_io_bus_DAT_MISO_34 : std_logic;
  signal zz_io_bus_DAT_MISO_35 : std_logic;
  signal zz_io_bus_DAT_MISO_36 : std_logic;
  signal zz_io_bus_DAT_MISO_37 : std_logic;
  signal zz_io_bus_DAT_MISO_38 : std_logic;
  signal zz_io_bus_DAT_MISO_39 : std_logic;
  signal zz_io_bus_DAT_MISO_40 : std_logic;
  signal zz_io_bus_DAT_MISO_41 : std_logic;
  signal zz_io_bus_DAT_MISO_42 : std_logic;
  signal zz_io_bus_DAT_MISO_43 : std_logic;
  signal zz_io_bus_DAT_MISO_44 : std_logic;
  signal zz_io_bus_DAT_MISO_45 : std_logic;
  signal zz_io_bus_DAT_MISO_46 : std_logic;
  signal zz_io_bus_DAT_MISO_47 : std_logic;
  signal zz_io_bus_DAT_MISO_48 : std_logic;
  signal zz_io_bus_DAT_MISO_49 : std_logic;
  signal zz_io_bus_DAT_MISO_50 : std_logic;
  signal zz_io_bus_DAT_MISO_51 : std_logic;
  signal zz_io_bus_DAT_MISO_52 : std_logic;
  signal zz_io_bus_DAT_MISO_53 : std_logic;
  signal zz_io_bus_DAT_MISO_54 : std_logic;
  signal zz_io_bus_DAT_MISO_55 : std_logic;
  signal zz_io_bus_DAT_MISO_56 : std_logic;
  signal zz_io_bus_DAT_MISO_57 : std_logic;
  signal zz_io_bus_DAT_MISO_58 : std_logic;
  signal zz_io_bus_DAT_MISO_59 : std_logic;
  signal zz_io_bus_DAT_MISO_60 : std_logic;
  signal zz_io_bus_DAT_MISO_61 : std_logic;
  signal zz_io_bus_DAT_MISO_62 : std_logic;
  signal zz_io_bus_DAT_MISO_63 : std_logic;
begin
  io_bus_ACK <= io_bus_ACK_read_buffer;
  zz_2 <= pkg_shiftLeft(io_bus_ADR,2);
  ctrl : entity work.GpioCtrl
    port map ( 
      io_gpio_pins_read => io_gpio_pins_read,
      io_gpio_pins_write => ctrl_io_gpio_pins_write,
      io_gpio_pins_writeEnable => ctrl_io_gpio_pins_writeEnable,
      io_config_write => ctrl_io_config_write,
      io_config_direction => ctrl_io_config_direction,
      io_value => ctrl_io_value,
      io_interrupt => ctrl_io_interrupt,
      io_irqHigh_valid => ctrl_io_irqHigh_valid,
      io_irqHigh_pending => ctrl_io_irqHigh_pending,
      io_irqLow_valid => ctrl_io_irqLow_valid,
      io_irqLow_pending => ctrl_io_irqLow_pending,
      io_irqRise_valid => ctrl_io_irqRise_valid,
      io_irqRise_pending => ctrl_io_irqRise_pending,
      io_irqFall_valid => ctrl_io_irqFall_valid,
      io_irqFall_pending => ctrl_io_irqFall_pending,
      clk => clk,
      reset => reset 
    );
  mapper_idCtrl : entity work.IpIdentificationCtrl
    port map ( 
      io_header => mapper_idCtrl_io_header,
      io_version => mapper_idCtrl_io_version,
      clk => clk,
      reset => reset 
    );
  interruptCtrl_4 : entity work.InterruptCtrl
    port map ( 
      io_inputs => interruptCtrl_4_io_inputs,
      io_clears => interruptCtrl_4_io_clears,
      io_masks => io_masks_driver,
      io_pendings => interruptCtrl_4_io_pendings,
      clk => clk,
      reset => reset 
    );
  interruptCtrl_5 : entity work.InterruptCtrl
    port map ( 
      io_inputs => interruptCtrl_5_io_inputs,
      io_clears => interruptCtrl_5_io_clears,
      io_masks => io_masks_driver_1,
      io_pendings => interruptCtrl_5_io_pendings,
      clk => clk,
      reset => reset 
    );
  interruptCtrl_6 : entity work.InterruptCtrl
    port map ( 
      io_inputs => interruptCtrl_6_io_inputs,
      io_clears => interruptCtrl_6_io_clears,
      io_masks => io_masks_driver_2,
      io_pendings => interruptCtrl_6_io_pendings,
      clk => clk,
      reset => reset 
    );
  interruptCtrl_7 : entity work.InterruptCtrl
    port map ( 
      io_inputs => interruptCtrl_7_io_inputs,
      io_clears => interruptCtrl_7_io_clears,
      io_masks => io_masks_driver_3,
      io_pendings => interruptCtrl_7_io_pendings,
      clk => clk,
      reset => reset 
    );
  io_gpio_pins_write <= ctrl_io_gpio_pins_write;
  io_gpio_pins_writeEnable <= ctrl_io_gpio_pins_writeEnable;
  io_interrupt <= ctrl_io_interrupt;
  process(zz_2,mapper_idCtrl_io_header,mapper_idCtrl_io_version,interruptCtrl_4_io_pendings,io_masks_driver,interruptCtrl_5_io_pendings,io_masks_driver_1,interruptCtrl_6_io_pendings,io_masks_driver_2,interruptCtrl_7_io_pendings,io_masks_driver_3,ctrl_io_value,zz_io_bus_DAT_MISO,zz_io_bus_DAT_MISO_2,zz_io_bus_DAT_MISO_4,zz_io_bus_DAT_MISO_6,zz_io_bus_DAT_MISO_8,zz_io_bus_DAT_MISO_10,zz_io_bus_DAT_MISO_12,zz_io_bus_DAT_MISO_14,zz_io_bus_DAT_MISO_16,zz_io_bus_DAT_MISO_18,zz_io_bus_DAT_MISO_20,zz_io_bus_DAT_MISO_22,zz_io_bus_DAT_MISO_24,zz_io_bus_DAT_MISO_26,zz_io_bus_DAT_MISO_28,zz_io_bus_DAT_MISO_30,zz_io_bus_DAT_MISO_32,zz_io_bus_DAT_MISO_34,zz_io_bus_DAT_MISO_36,zz_io_bus_DAT_MISO_38,zz_io_bus_DAT_MISO_40,zz_io_bus_DAT_MISO_42,zz_io_bus_DAT_MISO_44,zz_io_bus_DAT_MISO_46,zz_io_bus_DAT_MISO_48,zz_io_bus_DAT_MISO_50,zz_io_bus_DAT_MISO_52,zz_io_bus_DAT_MISO_54,zz_io_bus_DAT_MISO_56,zz_io_bus_DAT_MISO_58,zz_io_bus_DAT_MISO_60,zz_io_bus_DAT_MISO_62,zz_io_bus_DAT_MISO_1,zz_io_bus_DAT_MISO_3,zz_io_bus_DAT_MISO_5,zz_io_bus_DAT_MISO_7,zz_io_bus_DAT_MISO_9,zz_io_bus_DAT_MISO_11,zz_io_bus_DAT_MISO_13,zz_io_bus_DAT_MISO_15,zz_io_bus_DAT_MISO_17,zz_io_bus_DAT_MISO_19,zz_io_bus_DAT_MISO_21,zz_io_bus_DAT_MISO_23,zz_io_bus_DAT_MISO_25,zz_io_bus_DAT_MISO_27,zz_io_bus_DAT_MISO_29,zz_io_bus_DAT_MISO_31,zz_io_bus_DAT_MISO_33,zz_io_bus_DAT_MISO_35,zz_io_bus_DAT_MISO_37,zz_io_bus_DAT_MISO_39,zz_io_bus_DAT_MISO_41,zz_io_bus_DAT_MISO_43,zz_io_bus_DAT_MISO_45,zz_io_bus_DAT_MISO_47,zz_io_bus_DAT_MISO_49,zz_io_bus_DAT_MISO_51,zz_io_bus_DAT_MISO_53,zz_io_bus_DAT_MISO_55,zz_io_bus_DAT_MISO_57,zz_io_bus_DAT_MISO_59,zz_io_bus_DAT_MISO_61,zz_io_bus_DAT_MISO_63)
  begin
    io_bus_DAT_MISO <= pkg_stdLogicVector("00000000000000000000000000000000");
    case zz_2 is
      when "000000000000" =>
        io_bus_DAT_MISO(31 downto 0) <= mapper_idCtrl_io_header;
      when "000000000100" =>
        io_bus_DAT_MISO(31 downto 0) <= mapper_idCtrl_io_version;
      when "000000001000" =>
        io_bus_DAT_MISO(31 downto 0) <= pkg_cat(pkg_stdLogicVector("0000000000000001"),pkg_stdLogicVector("0000000000100000"));
      when "000000011000" =>
        io_bus_DAT_MISO(31 downto 0) <= interruptCtrl_4_io_pendings;
      when "000000011100" =>
        io_bus_DAT_MISO(31 downto 0) <= io_masks_driver;
      when "000000100000" =>
        io_bus_DAT_MISO(31 downto 0) <= interruptCtrl_5_io_pendings;
      when "000000100100" =>
        io_bus_DAT_MISO(31 downto 0) <= io_masks_driver_1;
      when "000000101000" =>
        io_bus_DAT_MISO(31 downto 0) <= interruptCtrl_6_io_pendings;
      when "000000101100" =>
        io_bus_DAT_MISO(31 downto 0) <= io_masks_driver_2;
      when "000000110000" =>
        io_bus_DAT_MISO(31 downto 0) <= interruptCtrl_7_io_pendings;
      when "000000110100" =>
        io_bus_DAT_MISO(31 downto 0) <= io_masks_driver_3;
      when "000000001100" =>
        io_bus_DAT_MISO(0 downto 0) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,0));
        io_bus_DAT_MISO(1 downto 1) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,1));
        io_bus_DAT_MISO(2 downto 2) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,2));
        io_bus_DAT_MISO(3 downto 3) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,3));
        io_bus_DAT_MISO(4 downto 4) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,4));
        io_bus_DAT_MISO(5 downto 5) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,5));
        io_bus_DAT_MISO(6 downto 6) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,6));
        io_bus_DAT_MISO(7 downto 7) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,7));
        io_bus_DAT_MISO(8 downto 8) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,8));
        io_bus_DAT_MISO(9 downto 9) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,9));
        io_bus_DAT_MISO(10 downto 10) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,10));
        io_bus_DAT_MISO(11 downto 11) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,11));
        io_bus_DAT_MISO(12 downto 12) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,12));
        io_bus_DAT_MISO(13 downto 13) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,13));
        io_bus_DAT_MISO(14 downto 14) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,14));
        io_bus_DAT_MISO(15 downto 15) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,15));
        io_bus_DAT_MISO(16 downto 16) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,16));
        io_bus_DAT_MISO(17 downto 17) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,17));
        io_bus_DAT_MISO(18 downto 18) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,18));
        io_bus_DAT_MISO(19 downto 19) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,19));
        io_bus_DAT_MISO(20 downto 20) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,20));
        io_bus_DAT_MISO(21 downto 21) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,21));
        io_bus_DAT_MISO(22 downto 22) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,22));
        io_bus_DAT_MISO(23 downto 23) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,23));
        io_bus_DAT_MISO(24 downto 24) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,24));
        io_bus_DAT_MISO(25 downto 25) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,25));
        io_bus_DAT_MISO(26 downto 26) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,26));
        io_bus_DAT_MISO(27 downto 27) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,27));
        io_bus_DAT_MISO(28 downto 28) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,28));
        io_bus_DAT_MISO(29 downto 29) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,29));
        io_bus_DAT_MISO(30 downto 30) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,30));
        io_bus_DAT_MISO(31 downto 31) <= pkg_toStdLogicVector(pkg_extract(ctrl_io_value,31));
      when "000000010000" =>
        io_bus_DAT_MISO(0 downto 0) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO);
        io_bus_DAT_MISO(1 downto 1) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_2);
        io_bus_DAT_MISO(2 downto 2) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_4);
        io_bus_DAT_MISO(3 downto 3) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_6);
        io_bus_DAT_MISO(4 downto 4) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_8);
        io_bus_DAT_MISO(5 downto 5) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_10);
        io_bus_DAT_MISO(6 downto 6) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_12);
        io_bus_DAT_MISO(7 downto 7) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_14);
        io_bus_DAT_MISO(8 downto 8) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_16);
        io_bus_DAT_MISO(9 downto 9) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_18);
        io_bus_DAT_MISO(10 downto 10) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_20);
        io_bus_DAT_MISO(11 downto 11) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_22);
        io_bus_DAT_MISO(12 downto 12) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_24);
        io_bus_DAT_MISO(13 downto 13) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_26);
        io_bus_DAT_MISO(14 downto 14) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_28);
        io_bus_DAT_MISO(15 downto 15) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_30);
        io_bus_DAT_MISO(16 downto 16) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_32);
        io_bus_DAT_MISO(17 downto 17) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_34);
        io_bus_DAT_MISO(18 downto 18) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_36);
        io_bus_DAT_MISO(19 downto 19) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_38);
        io_bus_DAT_MISO(20 downto 20) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_40);
        io_bus_DAT_MISO(21 downto 21) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_42);
        io_bus_DAT_MISO(22 downto 22) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_44);
        io_bus_DAT_MISO(23 downto 23) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_46);
        io_bus_DAT_MISO(24 downto 24) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_48);
        io_bus_DAT_MISO(25 downto 25) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_50);
        io_bus_DAT_MISO(26 downto 26) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_52);
        io_bus_DAT_MISO(27 downto 27) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_54);
        io_bus_DAT_MISO(28 downto 28) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_56);
        io_bus_DAT_MISO(29 downto 29) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_58);
        io_bus_DAT_MISO(30 downto 30) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_60);
        io_bus_DAT_MISO(31 downto 31) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_62);
      when "000000010100" =>
        io_bus_DAT_MISO(0 downto 0) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_1);
        io_bus_DAT_MISO(1 downto 1) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_3);
        io_bus_DAT_MISO(2 downto 2) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_5);
        io_bus_DAT_MISO(3 downto 3) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_7);
        io_bus_DAT_MISO(4 downto 4) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_9);
        io_bus_DAT_MISO(5 downto 5) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_11);
        io_bus_DAT_MISO(6 downto 6) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_13);
        io_bus_DAT_MISO(7 downto 7) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_15);
        io_bus_DAT_MISO(8 downto 8) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_17);
        io_bus_DAT_MISO(9 downto 9) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_19);
        io_bus_DAT_MISO(10 downto 10) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_21);
        io_bus_DAT_MISO(11 downto 11) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_23);
        io_bus_DAT_MISO(12 downto 12) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_25);
        io_bus_DAT_MISO(13 downto 13) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_27);
        io_bus_DAT_MISO(14 downto 14) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_29);
        io_bus_DAT_MISO(15 downto 15) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_31);
        io_bus_DAT_MISO(16 downto 16) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_33);
        io_bus_DAT_MISO(17 downto 17) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_35);
        io_bus_DAT_MISO(18 downto 18) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_37);
        io_bus_DAT_MISO(19 downto 19) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_39);
        io_bus_DAT_MISO(20 downto 20) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_41);
        io_bus_DAT_MISO(21 downto 21) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_43);
        io_bus_DAT_MISO(22 downto 22) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_45);
        io_bus_DAT_MISO(23 downto 23) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_47);
        io_bus_DAT_MISO(24 downto 24) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_49);
        io_bus_DAT_MISO(25 downto 25) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_51);
        io_bus_DAT_MISO(26 downto 26) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_53);
        io_bus_DAT_MISO(27 downto 27) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_55);
        io_bus_DAT_MISO(28 downto 28) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_57);
        io_bus_DAT_MISO(29 downto 29) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_59);
        io_bus_DAT_MISO(30 downto 30) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_61);
        io_bus_DAT_MISO(31 downto 31) <= pkg_toStdLogicVector(zz_io_bus_DAT_MISO_63);
      when others =>
    end case;
  end process;

  zz_1 <= (((io_bus_CYC and io_bus_STB) and ((io_bus_CYC and io_bus_ACK_read_buffer) and io_bus_STB)) and io_bus_WE);
  io_bus_ACK_read_buffer <= (zz_io_bus_ACK and io_bus_STB);
  process(zz_2,zz_1,io_bus_DAT_MOSI)
  begin
    interruptCtrl_4_io_clears <= pkg_stdLogicVector("00000000000000000000000000000000");
    case zz_2 is
      when "000000011000" =>
        if zz_1 = '1' then
          interruptCtrl_4_io_clears <= pkg_extract(io_bus_DAT_MOSI,31,0);
        end if;
      when others =>
    end case;
  end process;

  process(zz_2,zz_1,io_bus_DAT_MOSI)
  begin
    interruptCtrl_5_io_clears <= pkg_stdLogicVector("00000000000000000000000000000000");
    case zz_2 is
      when "000000100000" =>
        if zz_1 = '1' then
          interruptCtrl_5_io_clears <= pkg_extract(io_bus_DAT_MOSI,31,0);
        end if;
      when others =>
    end case;
  end process;

  process(zz_2,zz_1,io_bus_DAT_MOSI)
  begin
    interruptCtrl_6_io_clears <= pkg_stdLogicVector("00000000000000000000000000000000");
    case zz_2 is
      when "000000101000" =>
        if zz_1 = '1' then
          interruptCtrl_6_io_clears <= pkg_extract(io_bus_DAT_MOSI,31,0);
        end if;
      when others =>
    end case;
  end process;

  process(zz_2,zz_1,io_bus_DAT_MOSI)
  begin
    interruptCtrl_7_io_clears <= pkg_stdLogicVector("00000000000000000000000000000000");
    case zz_2 is
      when "000000110000" =>
        if zz_1 = '1' then
          interruptCtrl_7_io_clears <= pkg_extract(io_bus_DAT_MOSI,31,0);
        end if;
      when others =>
    end case;
  end process;

  process(zz_io_bus_DAT_MISO,zz_io_bus_DAT_MISO_2,zz_io_bus_DAT_MISO_4,zz_io_bus_DAT_MISO_6,zz_io_bus_DAT_MISO_8,zz_io_bus_DAT_MISO_10,zz_io_bus_DAT_MISO_12,zz_io_bus_DAT_MISO_14,zz_io_bus_DAT_MISO_16,zz_io_bus_DAT_MISO_18,zz_io_bus_DAT_MISO_20,zz_io_bus_DAT_MISO_22,zz_io_bus_DAT_MISO_24,zz_io_bus_DAT_MISO_26,zz_io_bus_DAT_MISO_28,zz_io_bus_DAT_MISO_30,zz_io_bus_DAT_MISO_32,zz_io_bus_DAT_MISO_34,zz_io_bus_DAT_MISO_36,zz_io_bus_DAT_MISO_38,zz_io_bus_DAT_MISO_40,zz_io_bus_DAT_MISO_42,zz_io_bus_DAT_MISO_44,zz_io_bus_DAT_MISO_46,zz_io_bus_DAT_MISO_48,zz_io_bus_DAT_MISO_50,zz_io_bus_DAT_MISO_52,zz_io_bus_DAT_MISO_54,zz_io_bus_DAT_MISO_56,zz_io_bus_DAT_MISO_58,zz_io_bus_DAT_MISO_60,zz_io_bus_DAT_MISO_62)
  begin
    ctrl_io_config_write(0) <= zz_io_bus_DAT_MISO;
    ctrl_io_config_write(1) <= zz_io_bus_DAT_MISO_2;
    ctrl_io_config_write(2) <= zz_io_bus_DAT_MISO_4;
    ctrl_io_config_write(3) <= zz_io_bus_DAT_MISO_6;
    ctrl_io_config_write(4) <= zz_io_bus_DAT_MISO_8;
    ctrl_io_config_write(5) <= zz_io_bus_DAT_MISO_10;
    ctrl_io_config_write(6) <= zz_io_bus_DAT_MISO_12;
    ctrl_io_config_write(7) <= zz_io_bus_DAT_MISO_14;
    ctrl_io_config_write(8) <= zz_io_bus_DAT_MISO_16;
    ctrl_io_config_write(9) <= zz_io_bus_DAT_MISO_18;
    ctrl_io_config_write(10) <= zz_io_bus_DAT_MISO_20;
    ctrl_io_config_write(11) <= zz_io_bus_DAT_MISO_22;
    ctrl_io_config_write(12) <= zz_io_bus_DAT_MISO_24;
    ctrl_io_config_write(13) <= zz_io_bus_DAT_MISO_26;
    ctrl_io_config_write(14) <= zz_io_bus_DAT_MISO_28;
    ctrl_io_config_write(15) <= zz_io_bus_DAT_MISO_30;
    ctrl_io_config_write(16) <= zz_io_bus_DAT_MISO_32;
    ctrl_io_config_write(17) <= zz_io_bus_DAT_MISO_34;
    ctrl_io_config_write(18) <= zz_io_bus_DAT_MISO_36;
    ctrl_io_config_write(19) <= zz_io_bus_DAT_MISO_38;
    ctrl_io_config_write(20) <= zz_io_bus_DAT_MISO_40;
    ctrl_io_config_write(21) <= zz_io_bus_DAT_MISO_42;
    ctrl_io_config_write(22) <= zz_io_bus_DAT_MISO_44;
    ctrl_io_config_write(23) <= zz_io_bus_DAT_MISO_46;
    ctrl_io_config_write(24) <= zz_io_bus_DAT_MISO_48;
    ctrl_io_config_write(25) <= zz_io_bus_DAT_MISO_50;
    ctrl_io_config_write(26) <= zz_io_bus_DAT_MISO_52;
    ctrl_io_config_write(27) <= zz_io_bus_DAT_MISO_54;
    ctrl_io_config_write(28) <= zz_io_bus_DAT_MISO_56;
    ctrl_io_config_write(29) <= zz_io_bus_DAT_MISO_58;
    ctrl_io_config_write(30) <= zz_io_bus_DAT_MISO_60;
    ctrl_io_config_write(31) <= zz_io_bus_DAT_MISO_62;
  end process;

  process(zz_io_bus_DAT_MISO_1,zz_io_bus_DAT_MISO_3,zz_io_bus_DAT_MISO_5,zz_io_bus_DAT_MISO_7,zz_io_bus_DAT_MISO_9,zz_io_bus_DAT_MISO_11,zz_io_bus_DAT_MISO_13,zz_io_bus_DAT_MISO_15,zz_io_bus_DAT_MISO_17,zz_io_bus_DAT_MISO_19,zz_io_bus_DAT_MISO_21,zz_io_bus_DAT_MISO_23,zz_io_bus_DAT_MISO_25,zz_io_bus_DAT_MISO_27,zz_io_bus_DAT_MISO_29,zz_io_bus_DAT_MISO_31,zz_io_bus_DAT_MISO_33,zz_io_bus_DAT_MISO_35,zz_io_bus_DAT_MISO_37,zz_io_bus_DAT_MISO_39,zz_io_bus_DAT_MISO_41,zz_io_bus_DAT_MISO_43,zz_io_bus_DAT_MISO_45,zz_io_bus_DAT_MISO_47,zz_io_bus_DAT_MISO_49,zz_io_bus_DAT_MISO_51,zz_io_bus_DAT_MISO_53,zz_io_bus_DAT_MISO_55,zz_io_bus_DAT_MISO_57,zz_io_bus_DAT_MISO_59,zz_io_bus_DAT_MISO_61,zz_io_bus_DAT_MISO_63)
  begin
    ctrl_io_config_direction(0) <= zz_io_bus_DAT_MISO_1;
    ctrl_io_config_direction(1) <= zz_io_bus_DAT_MISO_3;
    ctrl_io_config_direction(2) <= zz_io_bus_DAT_MISO_5;
    ctrl_io_config_direction(3) <= zz_io_bus_DAT_MISO_7;
    ctrl_io_config_direction(4) <= zz_io_bus_DAT_MISO_9;
    ctrl_io_config_direction(5) <= zz_io_bus_DAT_MISO_11;
    ctrl_io_config_direction(6) <= zz_io_bus_DAT_MISO_13;
    ctrl_io_config_direction(7) <= zz_io_bus_DAT_MISO_15;
    ctrl_io_config_direction(8) <= zz_io_bus_DAT_MISO_17;
    ctrl_io_config_direction(9) <= zz_io_bus_DAT_MISO_19;
    ctrl_io_config_direction(10) <= zz_io_bus_DAT_MISO_21;
    ctrl_io_config_direction(11) <= zz_io_bus_DAT_MISO_23;
    ctrl_io_config_direction(12) <= zz_io_bus_DAT_MISO_25;
    ctrl_io_config_direction(13) <= zz_io_bus_DAT_MISO_27;
    ctrl_io_config_direction(14) <= zz_io_bus_DAT_MISO_29;
    ctrl_io_config_direction(15) <= zz_io_bus_DAT_MISO_31;
    ctrl_io_config_direction(16) <= zz_io_bus_DAT_MISO_33;
    ctrl_io_config_direction(17) <= zz_io_bus_DAT_MISO_35;
    ctrl_io_config_direction(18) <= zz_io_bus_DAT_MISO_37;
    ctrl_io_config_direction(19) <= zz_io_bus_DAT_MISO_39;
    ctrl_io_config_direction(20) <= zz_io_bus_DAT_MISO_41;
    ctrl_io_config_direction(21) <= zz_io_bus_DAT_MISO_43;
    ctrl_io_config_direction(22) <= zz_io_bus_DAT_MISO_45;
    ctrl_io_config_direction(23) <= zz_io_bus_DAT_MISO_47;
    ctrl_io_config_direction(24) <= zz_io_bus_DAT_MISO_49;
    ctrl_io_config_direction(25) <= zz_io_bus_DAT_MISO_51;
    ctrl_io_config_direction(26) <= zz_io_bus_DAT_MISO_53;
    ctrl_io_config_direction(27) <= zz_io_bus_DAT_MISO_55;
    ctrl_io_config_direction(28) <= zz_io_bus_DAT_MISO_57;
    ctrl_io_config_direction(29) <= zz_io_bus_DAT_MISO_59;
    ctrl_io_config_direction(30) <= zz_io_bus_DAT_MISO_61;
    ctrl_io_config_direction(31) <= zz_io_bus_DAT_MISO_63;
  end process;

  process(ctrl_io_irqHigh_valid)
  begin
    interruptCtrl_4_io_inputs(0) <= pkg_extract(ctrl_io_irqHigh_valid,0);
    interruptCtrl_4_io_inputs(1) <= pkg_extract(ctrl_io_irqHigh_valid,1);
    interruptCtrl_4_io_inputs(2) <= pkg_extract(ctrl_io_irqHigh_valid,2);
    interruptCtrl_4_io_inputs(3) <= pkg_extract(ctrl_io_irqHigh_valid,3);
    interruptCtrl_4_io_inputs(4) <= pkg_extract(ctrl_io_irqHigh_valid,4);
    interruptCtrl_4_io_inputs(5) <= pkg_extract(ctrl_io_irqHigh_valid,5);
    interruptCtrl_4_io_inputs(6) <= pkg_extract(ctrl_io_irqHigh_valid,6);
    interruptCtrl_4_io_inputs(7) <= pkg_extract(ctrl_io_irqHigh_valid,7);
    interruptCtrl_4_io_inputs(8) <= pkg_extract(ctrl_io_irqHigh_valid,8);
    interruptCtrl_4_io_inputs(9) <= pkg_extract(ctrl_io_irqHigh_valid,9);
    interruptCtrl_4_io_inputs(10) <= pkg_extract(ctrl_io_irqHigh_valid,10);
    interruptCtrl_4_io_inputs(11) <= pkg_extract(ctrl_io_irqHigh_valid,11);
    interruptCtrl_4_io_inputs(12) <= pkg_extract(ctrl_io_irqHigh_valid,12);
    interruptCtrl_4_io_inputs(13) <= pkg_extract(ctrl_io_irqHigh_valid,13);
    interruptCtrl_4_io_inputs(14) <= pkg_extract(ctrl_io_irqHigh_valid,14);
    interruptCtrl_4_io_inputs(15) <= pkg_extract(ctrl_io_irqHigh_valid,15);
    interruptCtrl_4_io_inputs(16) <= pkg_extract(ctrl_io_irqHigh_valid,16);
    interruptCtrl_4_io_inputs(17) <= pkg_extract(ctrl_io_irqHigh_valid,17);
    interruptCtrl_4_io_inputs(18) <= pkg_extract(ctrl_io_irqHigh_valid,18);
    interruptCtrl_4_io_inputs(19) <= pkg_extract(ctrl_io_irqHigh_valid,19);
    interruptCtrl_4_io_inputs(20) <= pkg_extract(ctrl_io_irqHigh_valid,20);
    interruptCtrl_4_io_inputs(21) <= pkg_extract(ctrl_io_irqHigh_valid,21);
    interruptCtrl_4_io_inputs(22) <= pkg_extract(ctrl_io_irqHigh_valid,22);
    interruptCtrl_4_io_inputs(23) <= pkg_extract(ctrl_io_irqHigh_valid,23);
    interruptCtrl_4_io_inputs(24) <= pkg_extract(ctrl_io_irqHigh_valid,24);
    interruptCtrl_4_io_inputs(25) <= pkg_extract(ctrl_io_irqHigh_valid,25);
    interruptCtrl_4_io_inputs(26) <= pkg_extract(ctrl_io_irqHigh_valid,26);
    interruptCtrl_4_io_inputs(27) <= pkg_extract(ctrl_io_irqHigh_valid,27);
    interruptCtrl_4_io_inputs(28) <= pkg_extract(ctrl_io_irqHigh_valid,28);
    interruptCtrl_4_io_inputs(29) <= pkg_extract(ctrl_io_irqHigh_valid,29);
    interruptCtrl_4_io_inputs(30) <= pkg_extract(ctrl_io_irqHigh_valid,30);
    interruptCtrl_4_io_inputs(31) <= pkg_extract(ctrl_io_irqHigh_valid,31);
  end process;

  process(ctrl_io_irqLow_valid)
  begin
    interruptCtrl_5_io_inputs(0) <= pkg_extract(ctrl_io_irqLow_valid,0);
    interruptCtrl_5_io_inputs(1) <= pkg_extract(ctrl_io_irqLow_valid,1);
    interruptCtrl_5_io_inputs(2) <= pkg_extract(ctrl_io_irqLow_valid,2);
    interruptCtrl_5_io_inputs(3) <= pkg_extract(ctrl_io_irqLow_valid,3);
    interruptCtrl_5_io_inputs(4) <= pkg_extract(ctrl_io_irqLow_valid,4);
    interruptCtrl_5_io_inputs(5) <= pkg_extract(ctrl_io_irqLow_valid,5);
    interruptCtrl_5_io_inputs(6) <= pkg_extract(ctrl_io_irqLow_valid,6);
    interruptCtrl_5_io_inputs(7) <= pkg_extract(ctrl_io_irqLow_valid,7);
    interruptCtrl_5_io_inputs(8) <= pkg_extract(ctrl_io_irqLow_valid,8);
    interruptCtrl_5_io_inputs(9) <= pkg_extract(ctrl_io_irqLow_valid,9);
    interruptCtrl_5_io_inputs(10) <= pkg_extract(ctrl_io_irqLow_valid,10);
    interruptCtrl_5_io_inputs(11) <= pkg_extract(ctrl_io_irqLow_valid,11);
    interruptCtrl_5_io_inputs(12) <= pkg_extract(ctrl_io_irqLow_valid,12);
    interruptCtrl_5_io_inputs(13) <= pkg_extract(ctrl_io_irqLow_valid,13);
    interruptCtrl_5_io_inputs(14) <= pkg_extract(ctrl_io_irqLow_valid,14);
    interruptCtrl_5_io_inputs(15) <= pkg_extract(ctrl_io_irqLow_valid,15);
    interruptCtrl_5_io_inputs(16) <= pkg_extract(ctrl_io_irqLow_valid,16);
    interruptCtrl_5_io_inputs(17) <= pkg_extract(ctrl_io_irqLow_valid,17);
    interruptCtrl_5_io_inputs(18) <= pkg_extract(ctrl_io_irqLow_valid,18);
    interruptCtrl_5_io_inputs(19) <= pkg_extract(ctrl_io_irqLow_valid,19);
    interruptCtrl_5_io_inputs(20) <= pkg_extract(ctrl_io_irqLow_valid,20);
    interruptCtrl_5_io_inputs(21) <= pkg_extract(ctrl_io_irqLow_valid,21);
    interruptCtrl_5_io_inputs(22) <= pkg_extract(ctrl_io_irqLow_valid,22);
    interruptCtrl_5_io_inputs(23) <= pkg_extract(ctrl_io_irqLow_valid,23);
    interruptCtrl_5_io_inputs(24) <= pkg_extract(ctrl_io_irqLow_valid,24);
    interruptCtrl_5_io_inputs(25) <= pkg_extract(ctrl_io_irqLow_valid,25);
    interruptCtrl_5_io_inputs(26) <= pkg_extract(ctrl_io_irqLow_valid,26);
    interruptCtrl_5_io_inputs(27) <= pkg_extract(ctrl_io_irqLow_valid,27);
    interruptCtrl_5_io_inputs(28) <= pkg_extract(ctrl_io_irqLow_valid,28);
    interruptCtrl_5_io_inputs(29) <= pkg_extract(ctrl_io_irqLow_valid,29);
    interruptCtrl_5_io_inputs(30) <= pkg_extract(ctrl_io_irqLow_valid,30);
    interruptCtrl_5_io_inputs(31) <= pkg_extract(ctrl_io_irqLow_valid,31);
  end process;

  process(ctrl_io_irqRise_valid)
  begin
    interruptCtrl_6_io_inputs(0) <= pkg_extract(ctrl_io_irqRise_valid,0);
    interruptCtrl_6_io_inputs(1) <= pkg_extract(ctrl_io_irqRise_valid,1);
    interruptCtrl_6_io_inputs(2) <= pkg_extract(ctrl_io_irqRise_valid,2);
    interruptCtrl_6_io_inputs(3) <= pkg_extract(ctrl_io_irqRise_valid,3);
    interruptCtrl_6_io_inputs(4) <= pkg_extract(ctrl_io_irqRise_valid,4);
    interruptCtrl_6_io_inputs(5) <= pkg_extract(ctrl_io_irqRise_valid,5);
    interruptCtrl_6_io_inputs(6) <= pkg_extract(ctrl_io_irqRise_valid,6);
    interruptCtrl_6_io_inputs(7) <= pkg_extract(ctrl_io_irqRise_valid,7);
    interruptCtrl_6_io_inputs(8) <= pkg_extract(ctrl_io_irqRise_valid,8);
    interruptCtrl_6_io_inputs(9) <= pkg_extract(ctrl_io_irqRise_valid,9);
    interruptCtrl_6_io_inputs(10) <= pkg_extract(ctrl_io_irqRise_valid,10);
    interruptCtrl_6_io_inputs(11) <= pkg_extract(ctrl_io_irqRise_valid,11);
    interruptCtrl_6_io_inputs(12) <= pkg_extract(ctrl_io_irqRise_valid,12);
    interruptCtrl_6_io_inputs(13) <= pkg_extract(ctrl_io_irqRise_valid,13);
    interruptCtrl_6_io_inputs(14) <= pkg_extract(ctrl_io_irqRise_valid,14);
    interruptCtrl_6_io_inputs(15) <= pkg_extract(ctrl_io_irqRise_valid,15);
    interruptCtrl_6_io_inputs(16) <= pkg_extract(ctrl_io_irqRise_valid,16);
    interruptCtrl_6_io_inputs(17) <= pkg_extract(ctrl_io_irqRise_valid,17);
    interruptCtrl_6_io_inputs(18) <= pkg_extract(ctrl_io_irqRise_valid,18);
    interruptCtrl_6_io_inputs(19) <= pkg_extract(ctrl_io_irqRise_valid,19);
    interruptCtrl_6_io_inputs(20) <= pkg_extract(ctrl_io_irqRise_valid,20);
    interruptCtrl_6_io_inputs(21) <= pkg_extract(ctrl_io_irqRise_valid,21);
    interruptCtrl_6_io_inputs(22) <= pkg_extract(ctrl_io_irqRise_valid,22);
    interruptCtrl_6_io_inputs(23) <= pkg_extract(ctrl_io_irqRise_valid,23);
    interruptCtrl_6_io_inputs(24) <= pkg_extract(ctrl_io_irqRise_valid,24);
    interruptCtrl_6_io_inputs(25) <= pkg_extract(ctrl_io_irqRise_valid,25);
    interruptCtrl_6_io_inputs(26) <= pkg_extract(ctrl_io_irqRise_valid,26);
    interruptCtrl_6_io_inputs(27) <= pkg_extract(ctrl_io_irqRise_valid,27);
    interruptCtrl_6_io_inputs(28) <= pkg_extract(ctrl_io_irqRise_valid,28);
    interruptCtrl_6_io_inputs(29) <= pkg_extract(ctrl_io_irqRise_valid,29);
    interruptCtrl_6_io_inputs(30) <= pkg_extract(ctrl_io_irqRise_valid,30);
    interruptCtrl_6_io_inputs(31) <= pkg_extract(ctrl_io_irqRise_valid,31);
  end process;

  process(ctrl_io_irqFall_valid)
  begin
    interruptCtrl_7_io_inputs(0) <= pkg_extract(ctrl_io_irqFall_valid,0);
    interruptCtrl_7_io_inputs(1) <= pkg_extract(ctrl_io_irqFall_valid,1);
    interruptCtrl_7_io_inputs(2) <= pkg_extract(ctrl_io_irqFall_valid,2);
    interruptCtrl_7_io_inputs(3) <= pkg_extract(ctrl_io_irqFall_valid,3);
    interruptCtrl_7_io_inputs(4) <= pkg_extract(ctrl_io_irqFall_valid,4);
    interruptCtrl_7_io_inputs(5) <= pkg_extract(ctrl_io_irqFall_valid,5);
    interruptCtrl_7_io_inputs(6) <= pkg_extract(ctrl_io_irqFall_valid,6);
    interruptCtrl_7_io_inputs(7) <= pkg_extract(ctrl_io_irqFall_valid,7);
    interruptCtrl_7_io_inputs(8) <= pkg_extract(ctrl_io_irqFall_valid,8);
    interruptCtrl_7_io_inputs(9) <= pkg_extract(ctrl_io_irqFall_valid,9);
    interruptCtrl_7_io_inputs(10) <= pkg_extract(ctrl_io_irqFall_valid,10);
    interruptCtrl_7_io_inputs(11) <= pkg_extract(ctrl_io_irqFall_valid,11);
    interruptCtrl_7_io_inputs(12) <= pkg_extract(ctrl_io_irqFall_valid,12);
    interruptCtrl_7_io_inputs(13) <= pkg_extract(ctrl_io_irqFall_valid,13);
    interruptCtrl_7_io_inputs(14) <= pkg_extract(ctrl_io_irqFall_valid,14);
    interruptCtrl_7_io_inputs(15) <= pkg_extract(ctrl_io_irqFall_valid,15);
    interruptCtrl_7_io_inputs(16) <= pkg_extract(ctrl_io_irqFall_valid,16);
    interruptCtrl_7_io_inputs(17) <= pkg_extract(ctrl_io_irqFall_valid,17);
    interruptCtrl_7_io_inputs(18) <= pkg_extract(ctrl_io_irqFall_valid,18);
    interruptCtrl_7_io_inputs(19) <= pkg_extract(ctrl_io_irqFall_valid,19);
    interruptCtrl_7_io_inputs(20) <= pkg_extract(ctrl_io_irqFall_valid,20);
    interruptCtrl_7_io_inputs(21) <= pkg_extract(ctrl_io_irqFall_valid,21);
    interruptCtrl_7_io_inputs(22) <= pkg_extract(ctrl_io_irqFall_valid,22);
    interruptCtrl_7_io_inputs(23) <= pkg_extract(ctrl_io_irqFall_valid,23);
    interruptCtrl_7_io_inputs(24) <= pkg_extract(ctrl_io_irqFall_valid,24);
    interruptCtrl_7_io_inputs(25) <= pkg_extract(ctrl_io_irqFall_valid,25);
    interruptCtrl_7_io_inputs(26) <= pkg_extract(ctrl_io_irqFall_valid,26);
    interruptCtrl_7_io_inputs(27) <= pkg_extract(ctrl_io_irqFall_valid,27);
    interruptCtrl_7_io_inputs(28) <= pkg_extract(ctrl_io_irqFall_valid,28);
    interruptCtrl_7_io_inputs(29) <= pkg_extract(ctrl_io_irqFall_valid,29);
    interruptCtrl_7_io_inputs(30) <= pkg_extract(ctrl_io_irqFall_valid,30);
    interruptCtrl_7_io_inputs(31) <= pkg_extract(ctrl_io_irqFall_valid,31);
  end process;

  process(interruptCtrl_4_io_pendings)
  begin
    ctrl_io_irqHigh_pending(0) <= pkg_extract(interruptCtrl_4_io_pendings,0);
    ctrl_io_irqHigh_pending(1) <= pkg_extract(interruptCtrl_4_io_pendings,1);
    ctrl_io_irqHigh_pending(2) <= pkg_extract(interruptCtrl_4_io_pendings,2);
    ctrl_io_irqHigh_pending(3) <= pkg_extract(interruptCtrl_4_io_pendings,3);
    ctrl_io_irqHigh_pending(4) <= pkg_extract(interruptCtrl_4_io_pendings,4);
    ctrl_io_irqHigh_pending(5) <= pkg_extract(interruptCtrl_4_io_pendings,5);
    ctrl_io_irqHigh_pending(6) <= pkg_extract(interruptCtrl_4_io_pendings,6);
    ctrl_io_irqHigh_pending(7) <= pkg_extract(interruptCtrl_4_io_pendings,7);
    ctrl_io_irqHigh_pending(8) <= pkg_extract(interruptCtrl_4_io_pendings,8);
    ctrl_io_irqHigh_pending(9) <= pkg_extract(interruptCtrl_4_io_pendings,9);
    ctrl_io_irqHigh_pending(10) <= pkg_extract(interruptCtrl_4_io_pendings,10);
    ctrl_io_irqHigh_pending(11) <= pkg_extract(interruptCtrl_4_io_pendings,11);
    ctrl_io_irqHigh_pending(12) <= pkg_extract(interruptCtrl_4_io_pendings,12);
    ctrl_io_irqHigh_pending(13) <= pkg_extract(interruptCtrl_4_io_pendings,13);
    ctrl_io_irqHigh_pending(14) <= pkg_extract(interruptCtrl_4_io_pendings,14);
    ctrl_io_irqHigh_pending(15) <= pkg_extract(interruptCtrl_4_io_pendings,15);
    ctrl_io_irqHigh_pending(16) <= pkg_extract(interruptCtrl_4_io_pendings,16);
    ctrl_io_irqHigh_pending(17) <= pkg_extract(interruptCtrl_4_io_pendings,17);
    ctrl_io_irqHigh_pending(18) <= pkg_extract(interruptCtrl_4_io_pendings,18);
    ctrl_io_irqHigh_pending(19) <= pkg_extract(interruptCtrl_4_io_pendings,19);
    ctrl_io_irqHigh_pending(20) <= pkg_extract(interruptCtrl_4_io_pendings,20);
    ctrl_io_irqHigh_pending(21) <= pkg_extract(interruptCtrl_4_io_pendings,21);
    ctrl_io_irqHigh_pending(22) <= pkg_extract(interruptCtrl_4_io_pendings,22);
    ctrl_io_irqHigh_pending(23) <= pkg_extract(interruptCtrl_4_io_pendings,23);
    ctrl_io_irqHigh_pending(24) <= pkg_extract(interruptCtrl_4_io_pendings,24);
    ctrl_io_irqHigh_pending(25) <= pkg_extract(interruptCtrl_4_io_pendings,25);
    ctrl_io_irqHigh_pending(26) <= pkg_extract(interruptCtrl_4_io_pendings,26);
    ctrl_io_irqHigh_pending(27) <= pkg_extract(interruptCtrl_4_io_pendings,27);
    ctrl_io_irqHigh_pending(28) <= pkg_extract(interruptCtrl_4_io_pendings,28);
    ctrl_io_irqHigh_pending(29) <= pkg_extract(interruptCtrl_4_io_pendings,29);
    ctrl_io_irqHigh_pending(30) <= pkg_extract(interruptCtrl_4_io_pendings,30);
    ctrl_io_irqHigh_pending(31) <= pkg_extract(interruptCtrl_4_io_pendings,31);
  end process;

  process(interruptCtrl_5_io_pendings)
  begin
    ctrl_io_irqLow_pending(0) <= pkg_extract(interruptCtrl_5_io_pendings,0);
    ctrl_io_irqLow_pending(1) <= pkg_extract(interruptCtrl_5_io_pendings,1);
    ctrl_io_irqLow_pending(2) <= pkg_extract(interruptCtrl_5_io_pendings,2);
    ctrl_io_irqLow_pending(3) <= pkg_extract(interruptCtrl_5_io_pendings,3);
    ctrl_io_irqLow_pending(4) <= pkg_extract(interruptCtrl_5_io_pendings,4);
    ctrl_io_irqLow_pending(5) <= pkg_extract(interruptCtrl_5_io_pendings,5);
    ctrl_io_irqLow_pending(6) <= pkg_extract(interruptCtrl_5_io_pendings,6);
    ctrl_io_irqLow_pending(7) <= pkg_extract(interruptCtrl_5_io_pendings,7);
    ctrl_io_irqLow_pending(8) <= pkg_extract(interruptCtrl_5_io_pendings,8);
    ctrl_io_irqLow_pending(9) <= pkg_extract(interruptCtrl_5_io_pendings,9);
    ctrl_io_irqLow_pending(10) <= pkg_extract(interruptCtrl_5_io_pendings,10);
    ctrl_io_irqLow_pending(11) <= pkg_extract(interruptCtrl_5_io_pendings,11);
    ctrl_io_irqLow_pending(12) <= pkg_extract(interruptCtrl_5_io_pendings,12);
    ctrl_io_irqLow_pending(13) <= pkg_extract(interruptCtrl_5_io_pendings,13);
    ctrl_io_irqLow_pending(14) <= pkg_extract(interruptCtrl_5_io_pendings,14);
    ctrl_io_irqLow_pending(15) <= pkg_extract(interruptCtrl_5_io_pendings,15);
    ctrl_io_irqLow_pending(16) <= pkg_extract(interruptCtrl_5_io_pendings,16);
    ctrl_io_irqLow_pending(17) <= pkg_extract(interruptCtrl_5_io_pendings,17);
    ctrl_io_irqLow_pending(18) <= pkg_extract(interruptCtrl_5_io_pendings,18);
    ctrl_io_irqLow_pending(19) <= pkg_extract(interruptCtrl_5_io_pendings,19);
    ctrl_io_irqLow_pending(20) <= pkg_extract(interruptCtrl_5_io_pendings,20);
    ctrl_io_irqLow_pending(21) <= pkg_extract(interruptCtrl_5_io_pendings,21);
    ctrl_io_irqLow_pending(22) <= pkg_extract(interruptCtrl_5_io_pendings,22);
    ctrl_io_irqLow_pending(23) <= pkg_extract(interruptCtrl_5_io_pendings,23);
    ctrl_io_irqLow_pending(24) <= pkg_extract(interruptCtrl_5_io_pendings,24);
    ctrl_io_irqLow_pending(25) <= pkg_extract(interruptCtrl_5_io_pendings,25);
    ctrl_io_irqLow_pending(26) <= pkg_extract(interruptCtrl_5_io_pendings,26);
    ctrl_io_irqLow_pending(27) <= pkg_extract(interruptCtrl_5_io_pendings,27);
    ctrl_io_irqLow_pending(28) <= pkg_extract(interruptCtrl_5_io_pendings,28);
    ctrl_io_irqLow_pending(29) <= pkg_extract(interruptCtrl_5_io_pendings,29);
    ctrl_io_irqLow_pending(30) <= pkg_extract(interruptCtrl_5_io_pendings,30);
    ctrl_io_irqLow_pending(31) <= pkg_extract(interruptCtrl_5_io_pendings,31);
  end process;

  process(interruptCtrl_6_io_pendings)
  begin
    ctrl_io_irqRise_pending(0) <= pkg_extract(interruptCtrl_6_io_pendings,0);
    ctrl_io_irqRise_pending(1) <= pkg_extract(interruptCtrl_6_io_pendings,1);
    ctrl_io_irqRise_pending(2) <= pkg_extract(interruptCtrl_6_io_pendings,2);
    ctrl_io_irqRise_pending(3) <= pkg_extract(interruptCtrl_6_io_pendings,3);
    ctrl_io_irqRise_pending(4) <= pkg_extract(interruptCtrl_6_io_pendings,4);
    ctrl_io_irqRise_pending(5) <= pkg_extract(interruptCtrl_6_io_pendings,5);
    ctrl_io_irqRise_pending(6) <= pkg_extract(interruptCtrl_6_io_pendings,6);
    ctrl_io_irqRise_pending(7) <= pkg_extract(interruptCtrl_6_io_pendings,7);
    ctrl_io_irqRise_pending(8) <= pkg_extract(interruptCtrl_6_io_pendings,8);
    ctrl_io_irqRise_pending(9) <= pkg_extract(interruptCtrl_6_io_pendings,9);
    ctrl_io_irqRise_pending(10) <= pkg_extract(interruptCtrl_6_io_pendings,10);
    ctrl_io_irqRise_pending(11) <= pkg_extract(interruptCtrl_6_io_pendings,11);
    ctrl_io_irqRise_pending(12) <= pkg_extract(interruptCtrl_6_io_pendings,12);
    ctrl_io_irqRise_pending(13) <= pkg_extract(interruptCtrl_6_io_pendings,13);
    ctrl_io_irqRise_pending(14) <= pkg_extract(interruptCtrl_6_io_pendings,14);
    ctrl_io_irqRise_pending(15) <= pkg_extract(interruptCtrl_6_io_pendings,15);
    ctrl_io_irqRise_pending(16) <= pkg_extract(interruptCtrl_6_io_pendings,16);
    ctrl_io_irqRise_pending(17) <= pkg_extract(interruptCtrl_6_io_pendings,17);
    ctrl_io_irqRise_pending(18) <= pkg_extract(interruptCtrl_6_io_pendings,18);
    ctrl_io_irqRise_pending(19) <= pkg_extract(interruptCtrl_6_io_pendings,19);
    ctrl_io_irqRise_pending(20) <= pkg_extract(interruptCtrl_6_io_pendings,20);
    ctrl_io_irqRise_pending(21) <= pkg_extract(interruptCtrl_6_io_pendings,21);
    ctrl_io_irqRise_pending(22) <= pkg_extract(interruptCtrl_6_io_pendings,22);
    ctrl_io_irqRise_pending(23) <= pkg_extract(interruptCtrl_6_io_pendings,23);
    ctrl_io_irqRise_pending(24) <= pkg_extract(interruptCtrl_6_io_pendings,24);
    ctrl_io_irqRise_pending(25) <= pkg_extract(interruptCtrl_6_io_pendings,25);
    ctrl_io_irqRise_pending(26) <= pkg_extract(interruptCtrl_6_io_pendings,26);
    ctrl_io_irqRise_pending(27) <= pkg_extract(interruptCtrl_6_io_pendings,27);
    ctrl_io_irqRise_pending(28) <= pkg_extract(interruptCtrl_6_io_pendings,28);
    ctrl_io_irqRise_pending(29) <= pkg_extract(interruptCtrl_6_io_pendings,29);
    ctrl_io_irqRise_pending(30) <= pkg_extract(interruptCtrl_6_io_pendings,30);
    ctrl_io_irqRise_pending(31) <= pkg_extract(interruptCtrl_6_io_pendings,31);
  end process;

  process(interruptCtrl_7_io_pendings)
  begin
    ctrl_io_irqFall_pending(0) <= pkg_extract(interruptCtrl_7_io_pendings,0);
    ctrl_io_irqFall_pending(1) <= pkg_extract(interruptCtrl_7_io_pendings,1);
    ctrl_io_irqFall_pending(2) <= pkg_extract(interruptCtrl_7_io_pendings,2);
    ctrl_io_irqFall_pending(3) <= pkg_extract(interruptCtrl_7_io_pendings,3);
    ctrl_io_irqFall_pending(4) <= pkg_extract(interruptCtrl_7_io_pendings,4);
    ctrl_io_irqFall_pending(5) <= pkg_extract(interruptCtrl_7_io_pendings,5);
    ctrl_io_irqFall_pending(6) <= pkg_extract(interruptCtrl_7_io_pendings,6);
    ctrl_io_irqFall_pending(7) <= pkg_extract(interruptCtrl_7_io_pendings,7);
    ctrl_io_irqFall_pending(8) <= pkg_extract(interruptCtrl_7_io_pendings,8);
    ctrl_io_irqFall_pending(9) <= pkg_extract(interruptCtrl_7_io_pendings,9);
    ctrl_io_irqFall_pending(10) <= pkg_extract(interruptCtrl_7_io_pendings,10);
    ctrl_io_irqFall_pending(11) <= pkg_extract(interruptCtrl_7_io_pendings,11);
    ctrl_io_irqFall_pending(12) <= pkg_extract(interruptCtrl_7_io_pendings,12);
    ctrl_io_irqFall_pending(13) <= pkg_extract(interruptCtrl_7_io_pendings,13);
    ctrl_io_irqFall_pending(14) <= pkg_extract(interruptCtrl_7_io_pendings,14);
    ctrl_io_irqFall_pending(15) <= pkg_extract(interruptCtrl_7_io_pendings,15);
    ctrl_io_irqFall_pending(16) <= pkg_extract(interruptCtrl_7_io_pendings,16);
    ctrl_io_irqFall_pending(17) <= pkg_extract(interruptCtrl_7_io_pendings,17);
    ctrl_io_irqFall_pending(18) <= pkg_extract(interruptCtrl_7_io_pendings,18);
    ctrl_io_irqFall_pending(19) <= pkg_extract(interruptCtrl_7_io_pendings,19);
    ctrl_io_irqFall_pending(20) <= pkg_extract(interruptCtrl_7_io_pendings,20);
    ctrl_io_irqFall_pending(21) <= pkg_extract(interruptCtrl_7_io_pendings,21);
    ctrl_io_irqFall_pending(22) <= pkg_extract(interruptCtrl_7_io_pendings,22);
    ctrl_io_irqFall_pending(23) <= pkg_extract(interruptCtrl_7_io_pendings,23);
    ctrl_io_irqFall_pending(24) <= pkg_extract(interruptCtrl_7_io_pendings,24);
    ctrl_io_irqFall_pending(25) <= pkg_extract(interruptCtrl_7_io_pendings,25);
    ctrl_io_irqFall_pending(26) <= pkg_extract(interruptCtrl_7_io_pendings,26);
    ctrl_io_irqFall_pending(27) <= pkg_extract(interruptCtrl_7_io_pendings,27);
    ctrl_io_irqFall_pending(28) <= pkg_extract(interruptCtrl_7_io_pendings,28);
    ctrl_io_irqFall_pending(29) <= pkg_extract(interruptCtrl_7_io_pendings,29);
    ctrl_io_irqFall_pending(30) <= pkg_extract(interruptCtrl_7_io_pendings,30);
    ctrl_io_irqFall_pending(31) <= pkg_extract(interruptCtrl_7_io_pendings,31);
  end process;

  process(clk, reset)
  begin
    if reset = '1' then
      zz_io_bus_ACK <= pkg_toStdLogic(false);
      io_masks_driver <= pkg_stdLogicVector("00000000000000000000000000000000");
      io_masks_driver_1 <= pkg_stdLogicVector("00000000000000000000000000000000");
      io_masks_driver_2 <= pkg_stdLogicVector("00000000000000000000000000000000");
      io_masks_driver_3 <= pkg_stdLogicVector("00000000000000000000000000000000");
      zz_io_bus_DAT_MISO <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_1 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_2 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_3 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_4 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_5 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_6 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_7 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_8 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_9 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_10 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_11 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_12 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_13 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_14 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_15 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_16 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_17 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_18 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_19 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_20 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_21 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_22 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_23 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_24 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_25 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_26 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_27 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_28 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_29 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_30 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_31 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_32 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_33 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_34 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_35 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_36 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_37 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_38 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_39 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_40 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_41 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_42 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_43 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_44 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_45 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_46 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_47 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_48 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_49 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_50 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_51 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_52 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_53 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_54 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_55 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_56 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_57 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_58 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_59 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_60 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_61 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_62 <= pkg_toStdLogic(false);
      zz_io_bus_DAT_MISO_63 <= pkg_toStdLogic(false);
    elsif rising_edge(clk) then
      zz_io_bus_ACK <= (io_bus_STB and io_bus_CYC);
      case zz_2 is
        when "000000011100" =>
          if zz_1 = '1' then
            io_masks_driver <= pkg_extract(io_bus_DAT_MOSI,31,0);
          end if;
        when "000000100100" =>
          if zz_1 = '1' then
            io_masks_driver_1 <= pkg_extract(io_bus_DAT_MOSI,31,0);
          end if;
        when "000000101100" =>
          if zz_1 = '1' then
            io_masks_driver_2 <= pkg_extract(io_bus_DAT_MOSI,31,0);
          end if;
        when "000000110100" =>
          if zz_1 = '1' then
            io_masks_driver_3 <= pkg_extract(io_bus_DAT_MOSI,31,0);
          end if;
        when "000000010000" =>
          if zz_1 = '1' then
            zz_io_bus_DAT_MISO <= pkg_extract(io_bus_DAT_MOSI,0);
            zz_io_bus_DAT_MISO_2 <= pkg_extract(io_bus_DAT_MOSI,1);
            zz_io_bus_DAT_MISO_4 <= pkg_extract(io_bus_DAT_MOSI,2);
            zz_io_bus_DAT_MISO_6 <= pkg_extract(io_bus_DAT_MOSI,3);
            zz_io_bus_DAT_MISO_8 <= pkg_extract(io_bus_DAT_MOSI,4);
            zz_io_bus_DAT_MISO_10 <= pkg_extract(io_bus_DAT_MOSI,5);
            zz_io_bus_DAT_MISO_12 <= pkg_extract(io_bus_DAT_MOSI,6);
            zz_io_bus_DAT_MISO_14 <= pkg_extract(io_bus_DAT_MOSI,7);
            zz_io_bus_DAT_MISO_16 <= pkg_extract(io_bus_DAT_MOSI,8);
            zz_io_bus_DAT_MISO_18 <= pkg_extract(io_bus_DAT_MOSI,9);
            zz_io_bus_DAT_MISO_20 <= pkg_extract(io_bus_DAT_MOSI,10);
            zz_io_bus_DAT_MISO_22 <= pkg_extract(io_bus_DAT_MOSI,11);
            zz_io_bus_DAT_MISO_24 <= pkg_extract(io_bus_DAT_MOSI,12);
            zz_io_bus_DAT_MISO_26 <= pkg_extract(io_bus_DAT_MOSI,13);
            zz_io_bus_DAT_MISO_28 <= pkg_extract(io_bus_DAT_MOSI,14);
            zz_io_bus_DAT_MISO_30 <= pkg_extract(io_bus_DAT_MOSI,15);
            zz_io_bus_DAT_MISO_32 <= pkg_extract(io_bus_DAT_MOSI,16);
            zz_io_bus_DAT_MISO_34 <= pkg_extract(io_bus_DAT_MOSI,17);
            zz_io_bus_DAT_MISO_36 <= pkg_extract(io_bus_DAT_MOSI,18);
            zz_io_bus_DAT_MISO_38 <= pkg_extract(io_bus_DAT_MOSI,19);
            zz_io_bus_DAT_MISO_40 <= pkg_extract(io_bus_DAT_MOSI,20);
            zz_io_bus_DAT_MISO_42 <= pkg_extract(io_bus_DAT_MOSI,21);
            zz_io_bus_DAT_MISO_44 <= pkg_extract(io_bus_DAT_MOSI,22);
            zz_io_bus_DAT_MISO_46 <= pkg_extract(io_bus_DAT_MOSI,23);
            zz_io_bus_DAT_MISO_48 <= pkg_extract(io_bus_DAT_MOSI,24);
            zz_io_bus_DAT_MISO_50 <= pkg_extract(io_bus_DAT_MOSI,25);
            zz_io_bus_DAT_MISO_52 <= pkg_extract(io_bus_DAT_MOSI,26);
            zz_io_bus_DAT_MISO_54 <= pkg_extract(io_bus_DAT_MOSI,27);
            zz_io_bus_DAT_MISO_56 <= pkg_extract(io_bus_DAT_MOSI,28);
            zz_io_bus_DAT_MISO_58 <= pkg_extract(io_bus_DAT_MOSI,29);
            zz_io_bus_DAT_MISO_60 <= pkg_extract(io_bus_DAT_MOSI,30);
            zz_io_bus_DAT_MISO_62 <= pkg_extract(io_bus_DAT_MOSI,31);
          end if;
        when "000000010100" =>
          if zz_1 = '1' then
            zz_io_bus_DAT_MISO_1 <= pkg_extract(io_bus_DAT_MOSI,0);
            zz_io_bus_DAT_MISO_3 <= pkg_extract(io_bus_DAT_MOSI,1);
            zz_io_bus_DAT_MISO_5 <= pkg_extract(io_bus_DAT_MOSI,2);
            zz_io_bus_DAT_MISO_7 <= pkg_extract(io_bus_DAT_MOSI,3);
            zz_io_bus_DAT_MISO_9 <= pkg_extract(io_bus_DAT_MOSI,4);
            zz_io_bus_DAT_MISO_11 <= pkg_extract(io_bus_DAT_MOSI,5);
            zz_io_bus_DAT_MISO_13 <= pkg_extract(io_bus_DAT_MOSI,6);
            zz_io_bus_DAT_MISO_15 <= pkg_extract(io_bus_DAT_MOSI,7);
            zz_io_bus_DAT_MISO_17 <= pkg_extract(io_bus_DAT_MOSI,8);
            zz_io_bus_DAT_MISO_19 <= pkg_extract(io_bus_DAT_MOSI,9);
            zz_io_bus_DAT_MISO_21 <= pkg_extract(io_bus_DAT_MOSI,10);
            zz_io_bus_DAT_MISO_23 <= pkg_extract(io_bus_DAT_MOSI,11);
            zz_io_bus_DAT_MISO_25 <= pkg_extract(io_bus_DAT_MOSI,12);
            zz_io_bus_DAT_MISO_27 <= pkg_extract(io_bus_DAT_MOSI,13);
            zz_io_bus_DAT_MISO_29 <= pkg_extract(io_bus_DAT_MOSI,14);
            zz_io_bus_DAT_MISO_31 <= pkg_extract(io_bus_DAT_MOSI,15);
            zz_io_bus_DAT_MISO_33 <= pkg_extract(io_bus_DAT_MOSI,16);
            zz_io_bus_DAT_MISO_35 <= pkg_extract(io_bus_DAT_MOSI,17);
            zz_io_bus_DAT_MISO_37 <= pkg_extract(io_bus_DAT_MOSI,18);
            zz_io_bus_DAT_MISO_39 <= pkg_extract(io_bus_DAT_MOSI,19);
            zz_io_bus_DAT_MISO_41 <= pkg_extract(io_bus_DAT_MOSI,20);
            zz_io_bus_DAT_MISO_43 <= pkg_extract(io_bus_DAT_MOSI,21);
            zz_io_bus_DAT_MISO_45 <= pkg_extract(io_bus_DAT_MOSI,22);
            zz_io_bus_DAT_MISO_47 <= pkg_extract(io_bus_DAT_MOSI,23);
            zz_io_bus_DAT_MISO_49 <= pkg_extract(io_bus_DAT_MOSI,24);
            zz_io_bus_DAT_MISO_51 <= pkg_extract(io_bus_DAT_MOSI,25);
            zz_io_bus_DAT_MISO_53 <= pkg_extract(io_bus_DAT_MOSI,26);
            zz_io_bus_DAT_MISO_55 <= pkg_extract(io_bus_DAT_MOSI,27);
            zz_io_bus_DAT_MISO_57 <= pkg_extract(io_bus_DAT_MOSI,28);
            zz_io_bus_DAT_MISO_59 <= pkg_extract(io_bus_DAT_MOSI,29);
            zz_io_bus_DAT_MISO_61 <= pkg_extract(io_bus_DAT_MOSI,30);
            zz_io_bus_DAT_MISO_63 <= pkg_extract(io_bus_DAT_MOSI,31);
          end if;
        when others =>
      end case;
    end if;
  end process;

end arch;

