----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 18:19:05
-- Design Name: 
-- Module Name: temporizador_tb - Behavioral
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

entity temporizador_tb is
end temporizador_tb;

architecture Simulacion of temporizador_tb is

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';
    signal habilitar : STD_LOGIC := '0';
    signal fin       : STD_LOGIC;

begin

    -- Instancia del temporizador
    UUT: entity work.temporizador
        generic map (
            G_TICKS_5S => 5
        )
        port map (
            clk       => clk,
            reset     => reset,
            habilitar => habilitar,
            fin       => fin
        );

    -- Reloj de 10 ns (100 MHz)
    proceso_reloj: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Prueba del temporizador
    proceso_estimulos: process
    begin

        -- Reiniciar
        reset <= '1';
        wait for 20 ns;

        reset <= '0';
        habilitar <= '1';

        -- Esperar a que termine el intervalo
        wait until fin = '1';
        wait for 1 ns;

        assert fin = '1'
            report "ERROR: No se ha generado el pulso"
            severity error;

        report "CORRECTO: Se ha generado el pulso fin"
            severity note;

        -- Comprobar que el pulso dura un ciclo
        wait until rising_edge(clk);
        wait for 1 ns;

        assert fin = '0'
            report "ERROR: fin no ha vuelto a cero"
            severity error;

        report "CORRECTO: El pulso ha durado un ciclo"
            severity note;

        habilitar <= '0';

        wait for 20 ns;

        report "SIMULACION FINALIZADA"
            severity note;

        wait;
    end process;

end Simulacion;
