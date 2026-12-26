library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity detector_botones is
    generic (
        G_DEBOUNCE_CYCLES : positive := 2000000
    );
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        botones : in  STD_LOGIC_VECTOR(3 downto 0);
        pulsos  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end detector_botones;

architecture Behavioral of detector_botones is

begin

    -- Cada boton tiene su propio sincronizador y antirrebote
    GEN_BOTONES: for i in 0 to 3 generate

        signal sync1 : STD_LOGIC := '0';
        signal sync2 : STD_LOGIC := '0';

        signal estado_estable : STD_LOGIC := '0';

        signal contador : natural range
            0 to G_DEBOUNCE_CYCLES-1 := 0;

    begin

        process(clk)
        begin
            if rising_edge(clk) then

                -- Sincronizacion de la entrada
                sync1 <= botones(i);
                sync2 <= sync1;

                -- Por defecto no hay pulsacion
                pulsos(i) <= '0';

                if reset = '1' then

                    sync1 <= '0';
                    sync2 <= '0';

                    estado_estable <= '0';
                    contador <= 0;

                elsif sync2 = estado_estable then

                    -- La entrada permanece estable
                    contador <= 0;

                else

                    -- La entrada ha cambiado:
                    -- esperamos a que permanezca estable

                    if contador = G_DEBOUNCE_CYCLES-1 then

                        estado_estable <= sync2;
                        contador <= 0;

                        -- Solo generamos pulso al pulsar,
                        -- no al soltar el boton

                        if sync2 = '1' then
                            pulsos(i) <= '1';
                        end if;

                    else

                        contador <= contador + 1;

                    end if;

                end if;

            end if;
        end process;

    end generate GEN_BOTONES;

end Behavioral;
