library IEEE;
use IEEE.std_logic_1164.all;

entity bin7seg is
  port (
    E : in  std_logic_vector(3 downto 0);
    S : out std_logic_vector(7 downto 0)
  );
end entity bin7seg;

-- 4-bit digit to 7-segment code, active low.
-- Bit 0 of S = segment A, ..., bit 7 = DP (enonce section 9).
-- A segment lights when its bit is 0. Values above 9 -> 11111111 (all off).
-- Dataflow only: selected signal assignment, no process.
architecture arch of bin7seg is
begin
  with E select
    S <= "11000000" when "0000", -- 0
         "11111001" when "0001", -- 1
         "10100100" when "0010", -- 2
         "10110000" when "0011", -- 3
         "10011001" when "0100", -- 4
         "10010010" when "0101", -- 5
         "10000010" when "0110", -- 6
         "11111000" when "0111", -- 7
         "10000000" when "1000", -- 8
         "10010000" when "1001", -- 9
         "11111111" when others; -- > 9 : all segments off
end arch;
