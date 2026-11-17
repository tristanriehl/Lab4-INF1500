library ieee;
use ieee.std_logic_1164.all;

entity Mux31_5b is
    port (
        E0  : in  std_logic_vector(4 downto 0);
        E1  : in  std_logic_vector(4 downto 0);
        E2  : in  std_logic_vector(4 downto 0);
        SEL : in  std_logic_vector(1 downto 0);
        S   : out std_logic_vector(4 downto 0)
    );
end Mux31_5b;

architecture arch of Mux31_5b is
begin
    with SEL select
        S <= E0      when "00",
             E1      when "01",
             E2      when "10",
             "00000" when others;
end arch;

