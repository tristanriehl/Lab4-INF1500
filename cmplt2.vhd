library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity complt2 is
  port (
    E : in  std_logic_vector(4 downto 0);
    S : out std_logic_vector(4 downto 0)
  );
end entity complt2;

-- Two's complement: invert all bits, then add 1.
-- Example: E = 11011 -> not E = 00100 -> +1 = 00101.
-- Dataflow only: concurrent signal assignment, no process.
architecture arch of complt2 is
begin
  S <= std_logic_vector(unsigned(not E) + 1);
end arch;
