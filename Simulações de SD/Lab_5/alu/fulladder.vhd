library ieee;
use ieee.std_logic_1164.all;

-- Somador completo
entity fulladder is
    port (
        a, b, cin : in  std_logic;
        s, cout   : out std_logic
    );
end entity fulladder;

architecture dataflow of fulladder is
begin
    s    <= a xor b xor cin;
    cout <= (a and b) or (a and cin) or (b and cin);
end architecture dataflow;

