library ieee;
use ieee.std_logic_1164.all;

entity calculadora is
    port(
        a, b          : in  std_logic_vector(5 downto 0);
        f, e, clk     : in  std_logic;
        leds          : out std_logic_vector(5 downto 0)
    );
end entity;

architecture calc of calculadora is
    component somador_subtrator is
        port(
            a, b : in  std_logic_vector(5 downto 0);
            sub  : in  std_logic;
            s    : out std_logic_vector(5 downto 0)
        );
    end component;

    component registrador_6bits is
        port(
            clk, ld : in  std_logic;
            d       : in  std_logic_vector(5 downto 0);
            q       : out std_logic_vector(5 downto 0)
        );
    end component;

    signal resultado : std_logic_vector(5 downto 0);
begin
    operacao : somador_subtrator port map (
        a   => a,
        b   => b,
        sub => f,
        s   => resultado
    );

    saida : registrador_6bits port map (
        clk => clk,
        ld  => e,
        d   => resultado,
        q   => leds
    );
end architecture;