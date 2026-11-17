library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bitshift is
  port (
    E : in std_logic_vector(4 downto 0);
    S : out std_logic_vector(4 downto 0)
  );
end entity bitshift;

architecture arch of bitshift is
begin
  S <= E(3 downto 0) & '0';

-- Selection des 3 bits du coté droit et ensuite met un 0 à la fin
end arch;
