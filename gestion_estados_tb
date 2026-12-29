library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gestion_estados_tb is
end gestion_estados_tb;

architecture Simulacion of gestion_estados_tb is

    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';

    signal destino : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal destino_valido : STD_LOGIC := '0';
    signal fin_tramo : STD_LOGIC := '0';

    signal piso_actual : STD_LOGIC_VECTOR(1 downto 0);
    signal subiendo : STD_LOGIC;
    signal bajando : STD_LOGIC;
    signal puerta_abierta : STD_LOGIC;
    signal moviendo : STD_LOGIC;
    signal habilitar_temporizador : STD_LOGIC;

begin

    UUT: entity work.gestion_estados
        port map (
            clk => clk,
            reset => reset,
            destino => destino,
            destino_valido => destino_valido,
            fin_tramo => fin_tramo,
            piso_actual => piso_actual,
            subiendo => subiendo,
            bajando => bajando,
            puerta_abierta => puerta_abierta,
            moviendo => moviendo,
            habilitar_temporizador => habilitar_temporizador
        );

    -- Reloj de 10 ns de periodo.
    proceso_reloj: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    proceso_estimulos: process
    begin

        -- RESET
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert piso_actual = "00" and
               puerta_abierta = '1' and
               moviendo = '0'
            report "ERROR: Estado inicial incorrecto"
            severity error;

        report "CORRECTO: Ascensor en piso 1 y puerta abierta"
            severity note;

        -- Solicitar piso 3.
        wait until falling_edge(clk);
        destino <= "10";
        destino_valido <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert subiendo = '1' and
               puerta_abierta = '0' and
               habilitar_temporizador = '1'
            report "ERROR: No comienza a subir"
            severity error;

        report "CORRECTO: Ascensor comienza a subir"
            severity note;

        -- Primer tramo: llega al piso 2.
        wait until falling_edge(clk);
        fin_tramo <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert piso_actual = "01" and subiendo = '1'
            report "ERROR: No ha llegado correctamente al piso 2"
            severity error;

        report "CORRECTO: Ascensor llega al piso 2"
            severity note;

        -- Retirar el pulso.
        wait until falling_edge(clk);
        fin_tramo <= '0';

        -- Segundo tramo: llega al piso 3.
        wait until falling_edge(clk);
        fin_tramo <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert piso_actual = "10" and
               moviendo = '0' and
               puerta_abierta = '1'
            report "ERROR: No ha llegado correctamente al piso 3"
            severity error;

        report "CORRECTO: Llega al piso 3 y abre la puerta"
            severity note;

        wait until falling_edge(clk);
        fin_tramo <= '0';

        -- Solicitar piso 1 desde el piso 3.
        wait until falling_edge(clk);
        destino <= "00";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert bajando = '1' and
               puerta_abierta = '0'
            report "ERROR: No comienza a bajar"
            severity error;

        report "CORRECTO: Ascensor comienza a bajar"
            severity note;

        -- Primer tramo: llega al piso 2.
        wait until falling_edge(clk);
        fin_tramo <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert piso_actual = "01" and bajando = '1'
            report "ERROR: No ha bajado correctamente al piso 2"
            severity error;

        report "CORRECTO: Ascensor baja al piso 2"
            severity note;

        -- Segundo tramo: llega al piso 1.
        wait until falling_edge(clk);
        fin_tramo <= '0';

        wait until falling_edge(clk);
        fin_tramo <= '1';

        wait until rising_edge(clk);
        wait for 1 ns;

        assert piso_actual = "00" and
               moviendo = '0' and
               puerta_abierta = '1'
            report "ERROR: No ha llegado correctamente al piso 1"
            severity error;

        report "CORRECTO: Llega al piso 1 y abre la puerta"
            severity note;

        report "SIMULACION FINALIZADA CORRECTAMENTE"
            severity note;

        wait;

    end process;

end Simulacion;
