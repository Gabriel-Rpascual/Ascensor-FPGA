library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity detector_botones_tb is
end detector_botones_tb;

architecture Simulacion of detector_botones_tb is

    signal clk     : STD_LOGIC := '0';
    signal reset   : STD_LOGIC := '0';

    signal botones : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal pulsos  : STD_LOGIC_VECTOR(3 downto 0);

begin

    -- Instancia del detector
    UUT: entity work.detector_botones
        generic map (
            G_DEBOUNCE_CYCLES => 5
        )
        port map (
            clk     => clk,
            reset   => reset,
            botones => botones,
            pulsos  => pulsos
        );

    -- Reloj de 100 MHz
    proceso_reloj: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Estimulos de prueba
    proceso_estimulos: process
    begin

        -- 1. Reiniciar el circuito
        reset <= '1';
        wait for 20 ns;

        reset <= '0';
        wait for 20 ns;

        -- 1b. Prueba de rebotes (glitches) en boton 1 (bit 0)
        -- Cada rebote dura 2 ciclos (20 ns), menos que G_DEBOUNCE_CYCLES = 5
        botones(0) <= '1';
        wait for 20 ns;
        botones(0) <= '0';
        wait for 20 ns;
        botones(0) <= '1';
        wait for 30 ns; -- 3 ciclos: tampoco debe disparar
        botones(0) <= '0';
        wait for 100 ns;

        assert pulsos = "0000"
            report "ERROR: Un rebote corto genero un falso pulso"
            severity error;

        report "CORRECTO: Rebotes filtrados correctamente"
            severity note;

        -- 2. Pulsar boton del piso 1
        botones(0) <= '1';

        wait until pulsos(0) = '1';
        wait for 1 ns;

        assert pulsos = "0001"
            report "ERROR: Fallo en boton 1"
            severity error;

        report "CORRECTO: Boton 1 detectado"
            severity note;

        -- Comprobar que el pulso dura un ciclo
        wait until rising_edge(clk);
        wait for 1 ns;

        assert pulsos = "0000"
            report "ERROR: Pulso demasiado largo"
            severity error;

        -- Mantener pulsado: no debe repetir
        wait for 100 ns;

        assert pulsos = "0000"
            report "ERROR: Se repite la pulsacion"
            severity error;

        -- Soltar boton y verificar que NO hay pulso en el flanco de bajada
        botones(0) <= '0';
        wait for 100 ns;

        assert pulsos = "0000"
            report "ERROR: Se genero pulso al soltar el boton 1"
            severity error;

        report "CORRECTO: Sin pulso al soltar boton 1"
            severity note;

        -- 3. Pulsar boton del piso 3
        botones(2) <= '1';

        wait until pulsos(2) = '1';
        wait for 1 ns;

        assert pulsos = "0100"
            report "ERROR: Fallo en boton 3"
            severity error;

        report "CORRECTO: Boton 3 detectado"
            severity note;

        -- Comprobar fin del pulso
        wait until rising_edge(clk);
        wait for 1 ns;

        assert pulsos = "0000"
            report "ERROR: Pulso demasiado largo"
            severity error;

        -- Soltar boton y verificar que NO hay pulso al soltar
        botones(2) <= '0';
        wait for 100 ns;

        assert pulsos = "0000"
            report "ERROR: Se genero pulso al soltar el boton 3"
            severity error;

        report "SIMULACION FINALIZADA CORRECTAMENTE"
            severity note;

        wait;

    end process;

end Simulacion;
