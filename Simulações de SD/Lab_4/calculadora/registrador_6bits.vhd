library ieee;
use ieee.std_logic_1164.all;

entity registrador_6bits is
    port(
        clk, ld : in  std_logic;
        d       : in  std_logic_vector(5 downto 0);
        q       : out std_logic_vector(5 downto 0)
    );
end entity;

architecture behav of registrador_6bits is
begin
    process (clk)
    begin
        if (clk'event AND clk = '1' AND ld = '1') then
            q <= d;
        end if;
    end process;
end architecture behav;