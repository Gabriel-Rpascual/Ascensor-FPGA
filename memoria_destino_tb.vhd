----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 18:44:21
-- Design Name: 
-- Module Name: memoria_destino_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity memoria_destino_tb is
end memoria_destino_tb;

architecture Simulacion of memoria_destino_tb is

    signal clk     : STD_LOGIC := '0';
    signal reset   : STD_LOGIC := '0';

    signal pulsos  : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal ocupado : STD_LOGIC := '0';

    signal destino : STD_LOGIC_VECTOR(1 downto 0);
    signal valido  : STD_LOGIC;

begin

    -- Instancia del modulo
    UUT: entity work.memoria_destino
        port map (
            clk     => clk,
            reset   => reset,
            pulsos  => pulsos,
            ocupado => ocupado,
            destino => destino,
            valido  => valido
        );

    -- Reloj de 100 MHz
    proceso_reloj: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Pruebas
    proceso_estimulos: process
    begin

        -- 1. Reset
        reset <= '1';
        wait for 20 ns;

        reset <= '0';
        wait until falling_edge(clk);

        -- 2. Solicitar piso 4
        pulsos <= "1000";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert destino = "11" and valido = '1'
            report "ERROR: No se ha guardado el piso 4"
            severity error;

        report "CORRECTO: Destino piso 4 guardado"
            severity note;

        -- Retirar la pulsacion
        wait until falling_edge(clk);
        pulsos <= "0000";

        -- 3. Simular ascensor en movimiento
        ocupado <= '1';

        wait until falling_edge(clk);
        pulsos <= "0010";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert destino = "11"
            report "ERROR: El destino cambio estando ocupado"
            severity error;

        report "CORRECTO: Se ignoran llamadas en movimiento"
            severity note;

        -- 4. El ascensor vuelve a estar disponible
        wait until falling_edge(clk);
        pulsos <= "0000";
        ocupado <= '0';

        wait until falling_edge(clk);
        pulsos <= "0010";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert destino = "01" and valido = '1'
            report "ERROR: No se ha actualizado el destino"
            severity error;

        report "CORRECTO: Nuevo destino piso 2 guardado"
            severity note;

        wait until falling_edge(clk);
        pulsos <= "0000";

        report "SIMULACION FINALIZADA"
            severity note;

        wait;

    end process;

end Simulacion;