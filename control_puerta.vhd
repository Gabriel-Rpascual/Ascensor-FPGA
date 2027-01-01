----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 19:16:33
-- Design Name: 
-- Module Name: control_puerta - Behavioral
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

--Sexta parte programada

entity control_puerta is
    Port (
        puerta_abierta : in  STD_LOGIC;
        puerta         : out STD_LOGIC
    );
end control_puerta;

architecture Behavioral of control_puerta is
begin

    puerta <= puerta_abierta;

end Behavioral;
