----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 19:17:28
-- Design Name: 
-- Module Name: control_puerta_tb - Behavioral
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

entity control_puerta_tb is
end control_puerta_tb;

architecture Simulacion of control_puerta_tb is

    signal puerta_abierta : STD_LOGIC := '0';
    signal puerta : STD_LOGIC;

begin

    UUT: entity work.control_puerta
        port map (
            puerta_abierta => puerta_abierta,
            puerta => puerta
        );

    proceso_estimulos: process
    begin

        -- Puerta cerrada.
        puerta_abierta <= '0';
        wait for 10 ns;

        assert puerta = '0'
            report "ERROR: La puerta no esta cerrada"
            severity error;

        report "CORRECTO: Puerta cerrada" severity note;

        -- Puerta abierta.
        puerta_abierta <= '1';
        wait for 10 ns;

        assert puerta = '1'
            report "ERROR: La puerta no esta abierta"
            severity error;

        report "CORRECTO: Puerta abierta" severity note;

        report "SIMULACION FINALIZADA CORRECTAMENTE"
            severity note;

        wait;

    end process;

end Simulacion;