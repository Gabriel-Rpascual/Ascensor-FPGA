----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.12.2026 14:16:22
-- Design Name: 
-- Module Name: temporizador - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

--Primera parte programada

entity temporizador is
    
     --Esto es para no tener que esperar mucho tiempo en la testbench
    generic (
        G_TICKS_5S : positive := 500000000
    );
    
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        habilitar : in  STD_LOGIC;
        fin       : out STD_LOGIC
    );
end temporizador;

architecture Behavioral of temporizador is

    constant TIEMPO_5S : unsigned(28 downto 0) :=
        to_unsigned(G_TICKS_5S, 29);
        --Contador de 29 bits

    signal contador : unsigned(28 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                contador <= (others => '0');
                fin <= '0';

            elsif habilitar = '0' then
                contador <= (others => '0');
                fin <= '0';

            else
                if contador = TIEMPO_5S - 1 then
                    contador <= (others => '0');
                    fin <= '1';
                else
                    contador <= contador + 1;
                    fin <= '0';
                end if;
            end if;

        end if;
    end process;

end Behavioral;
