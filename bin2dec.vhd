library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bin2dec is
  port (
    E : in std_logic_vector(4 downto 0);
    S0 : out std_logic_vector(3 downto 0);
    S1 : out std_logic_vector(3 downto 0)
  );
end entity bin2dec;

  -- Implement the logic of turning it into the binary numbers
architecture arch of bin2dec is
begin
  process(E)
    variable val   : integer range 0 to 31;
    variable tens  : integer range 0 to 3;
    variable units : integer range 0 to 9;
  begin
    val := to_integer(unsigned(E));

    if val >= 30 then
      tens := 3; units := val - 30;
    elsif val >= 20 then
      tens := 2; units := val - 20;
    elsif val >= 10 then
      tens := 1; units := val - 10;
    else
      tens := 0; units := val;
    end if;

    S1 <= std_logic_vector(to_unsigned(tens, 4));
    S0 <= std_logic_vector(to_unsigned(units, 4));
  end process;
end arch;
