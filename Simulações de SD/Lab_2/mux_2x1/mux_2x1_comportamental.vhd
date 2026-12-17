entity mux_2x1_comportamental is 
    port(
        e0, e1, s0 : IN BIT;
        saida      : OUT BIT
    );
end mux_2x1_comportamental;

architecture comportamental_2x1 of mux_2x1_comportamental is
begin
    with s0 select
        saida <= e0 when '0',
                 e1 when '1';
end comportamental_2x1;