library ieee;
use ieee.std_logic_1164.all;

entity somador_subtrator is
    port(
        a, b : in  std_logic_vector(5 downto 0);
        sub  : in  std_logic;
        s    : out std_logic_vector(5 downto 0)
    );
end entity;

architecture estrutural of somador_subtrator is
    component mux2x1_6bits is
        port(
            i0, i1 : in  std_logic_vector(5 downto 0);
            s      : in  std_logic;
            d      : out std_logic_vector(5 downto 0)
        );
    end component;

    component somador_6bits is
        port(
            A_val, B_val : in  std_logic_vector(5 downto 0);
            ci_inicial   : in  std_logic;
            saida        : out std_logic_vector(5 downto 0);
            co_soma      : out std_logic
        );
    end component;

    signal b_invertido : std_logic_vector(5 downto 0);
    signal b_mux       : std_logic_vector(5 downto 0);
begin
    b_invertido <= not b;

    seletor_b : mux2x1_6bits port map (
        i0 => b,
        i1 => b_invertido,
        s  => sub,
        d  => b_mux
    );

    soma : somador_6bits port map (
        A_val      => a,
        B_val      => b_mux,
        ci_inicial => sub,
        saida      => s,
        co_soma    => open
    );
end architecture;