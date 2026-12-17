entity mux_4x1_comportamental is 
    port(
        e0, e1, e2, e3, s0, s1   : IN BIT;
        saida_4x1_comportamental : OUT BIT
    );
end mux_4x1_comportamental;

architecture mux_4x1_comport_com_mux_2x1 of mux_4x1_comportamental is
    component mux_2x1_comportamental is
        port(
            e0, e1, s0 : IN BIT;
            saida      : OUT BIT
        );
    end component;
    
    signal aux1, aux2 : BIT; -- sinais auxiliares entre os estágios
begin
    -- Primeiro estágio: seleciona entre (e0, e1) e (e2, e3) usando s0 (LSB)
    mux1 : mux_2x1_comportamental port map(
        e0    => e0,
        e1    => e1,
        s0    => s0,
        saida => aux1
    );
                                                        
    mux2 : mux_2x1_comportamental port map(
        e0    => e2,
        e1    => e3,
        s0    => s0,
        saida => aux2
    );
                                                    
    -- Segundo estágio: seleciona entre aux1 e aux2 usando s1 (MSB)
    mux3 : mux_2x1_comportamental port map(
        e0    => aux1,
        e1    => aux2,
        s0    => s1,
        saida => saida_4x1_comportamental
    );
end mux_4x1_comport_com_mux_2x1;