----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 18:40:54
-- Design Name: 
-- Module Name: memoria_destino - Behavioral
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

--Tercera parte programada

entity memoria_destino is
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;

        pulsos  : in  STD_LOGIC_VECTOR(3 downto 0);
        ocupado : in  STD_LOGIC;

        destino : out STD_LOGIC_VECTOR(1 downto 0);
        valido  : out STD_LOGIC
    );
end memoria_destino;

architecture Behavioral of memoria_destino is

    signal destino_reg : STD_LOGIC_VECTOR(1 downto 0)
                         := "00";

    signal valido_reg : STD_LOGIC := '0';

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then

                destino_reg <= "00";
                valido_reg <= '0';

            elsif ocupado = '0' then

                -- Prioridad: piso 1, piso 2,
                -- piso 3 y finalmente piso 4.

                if pulsos(0) = '1' then

                    destino_reg <= "00";
                    valido_reg <= '1';

                elsif pulsos(1) = '1' then

                    destino_reg <= "01";
                    valido_reg <= '1';

                elsif pulsos(2) = '1' then

                    destino_reg <= "10";
                    valido_reg <= '1';

                elsif pulsos(3) = '1' then

                    destino_reg <= "11";
                    valido_reg <= '1';

                end if;

            end if;

        end if;
    end process;

    destino <= destino_reg;
    valido <= valido_reg;

end Behavioral;