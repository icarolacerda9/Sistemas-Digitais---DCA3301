library ieee;
use ieee.std_logic_1164.all;

entity somador_completo is
    port(
        a, b, ci : in  std_logic;
        s, co    : out std_logic
    );
end entity somador_completo;

architecture portas of somador_completo is
begin
    s  <= a XOR b XOR ci;
    co <= (a AND b) OR (a AND ci) OR (b AND ci);
end architecture portas;