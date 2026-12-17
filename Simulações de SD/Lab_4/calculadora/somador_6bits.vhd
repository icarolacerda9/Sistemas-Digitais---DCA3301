library ieee;
use ieee.std_logic_1164.all;

entity somador_6bits is
    port(
        A_val, B_val : in  std_logic_vector(5 downto 0);
        ci_inicial   : in  std_logic;
        saida        : out std_logic_vector(5 downto 0);
        co_soma      : out std_logic
    );
end entity;

architecture behavior of somador_6bits is
    signal ci_entradas : std_logic_vector(4 downto 0);

    component somador_completo is
        port(
            a, b, ci : in  std_logic;
            s, co    : out std_logic
        );
    end component;
begin
    u1 : somador_completo port map (a => A_val(0), b => B_val(0), ci => ci_inicial,   s => saida(0), co => ci_entradas(0));
    u2 : somador_completo port map (a => A_val(1), b => B_val(1), ci => ci_entradas(0), s => saida(1), co => ci_entradas(1));
    u3 : somador_completo port map (a => A_val(2), b => B_val(2), ci => ci_entradas(1), s => saida(2), co => ci_entradas(2));
    u4 : somador_completo port map (a => A_val(3), b => B_val(3), ci => ci_entradas(2), s => saida(3), co => ci_entradas(3));
    u5 : somador_completo port map (a => A_val(4), b => B_val(4), ci => ci_entradas(3), s => saida(4), co => ci_entradas(4));
    u6 : somador_completo port map (a => A_val(5), b => B_val(5), ci => ci_entradas(4), s => saida(5), co => co_soma);
end architecture behavior;