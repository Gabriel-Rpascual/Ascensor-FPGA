library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_ascensor_tb is
end control_ascensor_tb;

architecture Simulacion of control_ascensor_tb is

    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal botones : STD_LOGIC_VECTOR(3 downto 0) := "0000";

    signal motor : STD_LOGIC_VECTOR(1 downto 0);
    signal puerta : STD_LOGIC;
    signal piso_actual : STD_LOGIC_VECTOR(1 downto 0);

begin

    UUT: entity work.control_ascensor
        generic map (
            G_TICKS_5S => 5,
            G_DEBOUNCE_CYCLES => 3
        )
        port map (
            clk => clk,
            reset => reset,
            botones => botones,
            motor => motor,
            puerta => puerta,
            piso_actual => piso_actual
        );

    proceso_reloj: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    proceso_estimulos: process
    begin

        -- Reset.
        reset <= '1';
        wait for 30 ns;
        reset <= '0';

        wait for 20 ns;

        assert piso_actual = "00" and
               motor = "00" and
               puerta = '1'
            report "ERROR: Estado inicial incorrecto"
            severity error;

        report "CORRECTO: Ascensor inicializado en piso 1"
            severity note;

        -- Solicitar piso 3.
        wait until falling_edge(clk);
        botones <= "0100";

        wait for 50 ns;
        botones <= "0000";

        -- Esperar el desplazamiento hasta el piso 3.
        wait until piso_actual = "10";
        wait for 1 ns;

        assert motor = "00" and puerta = '1'
            report "ERROR: Llegada al piso 3 incorrecta"
            severity error;

        report "CORRECTO: Ascensor llega al piso 3"
            severity note;

        -- Solicitar piso 1.
        wait until falling_edge(clk);
        botones <= "0001";

        wait for 50 ns;
        botones <= "0000";

        -- Esperar el desplazamiento hasta el piso 1.
        wait until piso_actual = "00";
        wait for 1 ns;

        assert motor = "00" and puerta = '1'
            report "ERROR: Llegada al piso 1 incorrecta"
            severity error;

        report "CORRECTO: Ascensor regresa al piso 1"
            severity note;

        report "SIMULACION FINALIZADA CORRECTAMENTE"
            severity note;

        wait;

    end process;

end Simulacion;
