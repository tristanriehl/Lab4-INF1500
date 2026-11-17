library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bin2dec is
  port (
    E : in std_logic_vector(4 downto 0);
    S1 : out std_logic_vector(3 downto 0);
    S2 : out std_logic_vector(3 downto 0)
  );
end entity bin2dec;

architecture arch of bin2dec is
begin
  -- Implement the logic of turning it into the binary numbers

end arch;
