library IEEE;
use IEEE.std_logic_1164.all;

entity Main is
  port (
    A         : in  std_logic_vector(4 downto 0);
    CLK       : in  std_logic;
    SEVEN_SEG : out std_logic_vector(7 downto 0);
    AN        : out std_logic_vector(7 downto 0)
  );
end entity Main;

-- Top level: structural only, wires the blocks together as in Figure 1.
architecture struct of Main is

  signal s_cplmt2   : std_logic_vector(4 downto 0);
  signal s_bitshift : std_logic_vector(4 downto 0);
  signal s_mux31    : std_logic_vector(4 downto 0);
  signal s_units    : std_logic_vector(3 downto 0);
  signal s_tens     : std_logic_vector(3 downto 0);
  signal s_mux21    : std_logic_vector(3 downto 0);
  signal s_mod_sel  : std_logic_vector(1 downto 0);
  signal s_unit_sel : std_logic;

  component complt2
    port (
      E : in  std_logic_vector(4 downto 0);
      S : out std_logic_vector(4 downto 0)
    );
  end component;

  component bitshift
    port (
      E : in  std_logic_vector(4 downto 0);
      S : out std_logic_vector(4 downto 0)
    );
  end component;

  component Mux31_5b
    port (
      E0  : in  std_logic_vector(4 downto 0);
      E1  : in  std_logic_vector(4 downto 0);
      E2  : in  std_logic_vector(4 downto 0);
      SEL : in  std_logic_vector(1 downto 0);
      S   : out std_logic_vector(4 downto 0)
    );
  end component;

  component bin2dec
    port (
      E  : in  std_logic_vector(4 downto 0);
      S0 : out std_logic_vector(3 downto 0);
      S1 : out std_logic_vector(3 downto 0)
    );
  end component;

  component mux21_4b
    port (
      E0  : in  std_logic_vector(3 downto 0);
      E1  : in  std_logic_vector(3 downto 0);
      SEL : in  std_logic;
      S   : out std_logic_vector(3 downto 0)
    );
  end component;

  component bin7seg
    port (
      E : in  std_logic_vector(3 downto 0);
      S : out std_logic_vector(7 downto 0)
    );
  end component;

  component gestAffichage
    port (
      CLK      : in  std_logic;
      MOD_SEL  : out std_logic_vector(1 downto 0);
      UNIT_SEL : out std_logic;
      AN       : out std_logic_vector(7 downto 0)
    );
  end component;

begin

  U_CMPLT2 : complt2 port map (
    E => A,
    S => s_cplmt2
  );

  U_BITSHIFT : bitshift port map (
    E => A,
    S => s_bitshift
  );

  U_MUX31 : Mux31_5b port map (
    E0  => A,
    E1  => s_cplmt2,
    E2  => s_bitshift,
    SEL => s_mod_sel,
    S   => s_mux31
  );

  U_BIN2DEC : bin2dec port map (
    E  => s_mux31,
    S0 => s_units,
    S1 => s_tens
  );

  U_MUX21 : mux21_4b port map (
    E0  => s_units,
    E1  => s_tens,
    SEL => s_unit_sel,
    S   => s_mux21
  );

  U_BIN7SEG : bin7seg port map (
    E => s_mux21,
    S => SEVEN_SEG
  );

  U_GEST : gestAffichage port map (
    CLK      => CLK,
    MOD_SEL  => s_mod_sel,
    UNIT_SEL => s_unit_sel,
    AN       => AN
  );

end struct;
