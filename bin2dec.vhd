library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bin2dec is
  port (
    E  : in  std_logic_vector(4 downto 0);
    S0 : out std_logic_vector(3 downto 0);
    S1 : out std_logic_vector(3 downto 0)
  );
end entity bin2dec;

-- Binary to decimal: E is 0 to 31, so the tens digit is only 0 to 3.
-- S0 = units, S1 = tens (enonce section 2).
-- Dataflow only: conditional signal assignments, no process.
architecture arch of bin2dec is
begin
  -- Tens digit: which decade E falls in
  S1 <= "0011" when unsigned(E) >= 30 else
        "0010" when unsigned(E) >= 20 else
        "0001" when unsigned(E) >= 10 else
        "0000";

  -- Units digit: E minus the tens part
  S0 <= std_logic_vector(resize(unsigned(E) - 30, 4)) when unsigned(E) >= 30 else
        std_logic_vector(resize(unsigned(E) - 20, 4)) when unsigned(E) >= 20 else
        std_logic_vector(resize(unsigned(E) - 10, 4)) when unsigned(E) >= 10 else
        E(3 downto 0);
end arch;
