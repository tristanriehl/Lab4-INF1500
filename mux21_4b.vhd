library IEEE;
use IEEE.std_logic_1164.all;

entity mux21_4b is
  port (
    E0  : in  std_logic_vector(3 downto 0);
    E1  : in  std_logic_vector(3 downto 0);
    SEL : in  std_logic;
    S   : out std_logic_vector(3 downto 0)
  );
end entity mux21_4b;

architecture arch of mux21_4b is
begin
  with SEL select
    S <= E0 when '0',
         E1 when others;
end arch;

