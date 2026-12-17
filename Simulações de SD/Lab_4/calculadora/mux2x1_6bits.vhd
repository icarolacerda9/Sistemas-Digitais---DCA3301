library ieee;
use ieee.std_logic_1164.all;

entity mux2x1_6bits is
    port(
        i0, i1 : in  std_logic_vector(5 downto 0);
        s      : in  std_logic;
        d      : out std_logic_vector(5 downto 0)
    );
end mux2x1_6bits;

architecture portas of mux2x1_6bits is
begin
    d(0) <= (i0(0) and (not s)) or (i1(0) and s);
    d(1) <= (i0(1) and (not s)) or (i1(1) and s);
    d(2) <= (i0(2) and (not s)) or (i1(2) and s);
    d(3) <= (i0(3) and (not s)) or (i1(3) and s);
    d(4) <= (i0(4) and (not s)) or (i1(4) and s);
    d(5) <= (i0(5) and (not s)) or (i1(5) and s);
end architecture;