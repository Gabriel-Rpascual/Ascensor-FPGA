library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

--Cuarta parte programada

entity gestion_estados is
    Port (
        clk                    : in  STD_LOGIC;
        reset                  : in  STD_LOGIC;

        destino                : in  STD_LOGIC_VECTOR(1 downto 0);
        destino_valido         : in  STD_LOGIC;
        fin_tramo              : in  STD_LOGIC;

        piso_actual            : out STD_LOGIC_VECTOR(1 downto 0);
        subiendo               : out STD_LOGIC;
        bajando                : out STD_LOGIC;
        puerta_abierta         : out STD_LOGIC;
        moviendo               : out STD_LOGIC;
        habilitar_temporizador : out STD_LOGIC
    );
end gestion_estados;

architecture Behavioral of gestion_estados is

    -- Estados internos de la máquina.
    type estado_t is (
        ESPERA,
        EST_SUBIENDO,
        EST_BAJANDO
    );

    signal estado : estado_t := ESPERA;

    -- 0 = piso 1, 1 = piso 2, 2 = piso 3, 3 = piso 4.
    signal piso_reg : integer range 0 to 3 := 0;

begin

    process(clk)
        variable destino_int : integer range 0 to 3;
    begin
        if rising_edge(clk) then

            if reset = '1' then
                estado <= ESPERA;
                piso_reg <= 0;

            else
                destino_int := to_integer(unsigned(destino));

                case estado is

                    when ESPERA =>

                        if destino_valido = '1' then

                            if destino_int > piso_reg then
                                estado <= EST_SUBIENDO;

                            elsif destino_int < piso_reg then
                                estado <= EST_BAJANDO;

                            end if;

                        end if;

                    when EST_SUBIENDO =>

                        if fin_tramo = '1' then

                            if piso_reg < 3 then
                                piso_reg <= piso_reg + 1;
                            end if;

                            if piso_reg + 1 = destino_int then
                                estado <= ESPERA;
                            end if;

                        end if;

                    when EST_BAJANDO =>

                        if fin_tramo = '1' then

                            if piso_reg > 0 then
                                piso_reg <= piso_reg - 1;
                            end if;

                            if piso_reg - 1 = destino_int then
                                estado <= ESPERA;
                            end if;

                        end if;

                end case;
            end if;
        end if;
    end process;

    -- Salidas de la máquina de estados.

    piso_actual <= std_logic_vector(to_unsigned(piso_reg, 2));

    subiendo <= '1' when estado = EST_SUBIENDO else '0';

    bajando <= '1' when estado = EST_BAJANDO else '0';

    moviendo <= '1' when
                estado = EST_SUBIENDO or estado = EST_BAJANDO
                else '0';

    habilitar_temporizador <= '1' when
                estado = EST_SUBIENDO or estado = EST_BAJANDO
                else '0';

    -- Puerta abierta mientras el ascensor está esperando.
    puerta_abierta <= '1' when estado = ESPERA else '0';

end Behavioral;
