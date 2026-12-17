library ieee;
use ieee.std_logic_1164.all;

entity marcapasso_comportamental is
    port(s, z, clk : in  std_logic;
         p, t      : out std_logic
    );
end marcapasso_comportamental;

architecture behavior of marcapasso_comportamental is
    type statetype is (S_ResetTemp, S_Espera, S_Contracao);
    signal currentstate, nextstate : statetype;
begin
    -- Registrador de estado
    statereg : process(clk)
    begin
        if (clk = '1' and clk'event) then
            currentstate <= nextstate;
        end if;
    end process;

    -- Logica combinacional (proximo estado + saidas)
    comblogic : process(currentstate, s, z)
    begin
        case currentstate is
            when S_ResetTemp =>
                t <= '1';
                p <= '0';
                nextstate <= S_Espera;

            when S_Espera =>
                t <= '0';
                p <= '0';
                if (s = '1') then            -- contracao natural (s tem prioridade)
                    nextstate <= S_ResetTemp;
                elsif (z = '1') then         -- s'z: temporizador chegou a 0
                    nextstate <= S_Contracao;
                else                         -- s'z': continua esperando
                    nextstate <= S_Espera;
                end if;

            when S_Contracao =>
                t <= '0';
                p <= '1';
                nextstate <= S_ResetTemp;

            when others =>
                t <= '0';
                p <= '0';
                nextstate <= S_ResetTemp;
        end case;
    end process;
end behavior;