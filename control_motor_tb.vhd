library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_motor_tb is
end control_motor_tb;

architecture Simulacion of control_motor_tb is

    signal subiendo : STD_LOGIC := '0';
    signal bajando  : STD_LOGIC := '0';
    signal motor    : STD_LOGIC_VECTOR(1 downto 0);

begin

    UUT: entity work.control_motor
        port map (
            subiendo => subiendo,
            bajando  => bajando,
            motor    => motor
        );

    proceso_estimulos: process
    begin

        -- Motor parado.
        subiendo <= '0';
        bajando <= '0';
        wait for 10 ns;

        assert motor = "00"
            report "ERROR: El motor no esta parado"
            severity error;

        report "CORRECTO: Motor parado" severity note;

        -- Motor subiendo.
        subiendo <= '1';
        bajando <= '0';
        wait for 10 ns;

        assert motor = "01"
            report "ERROR: Orden de subida incorrecta"
            severity error;

        report "CORRECTO: Motor subiendo" severity note;

        -- Motor bajando.
        subiendo <= '0';
        bajando <= '1';
        wait for 10 ns;

        assert motor = "10"
            report "ERROR: Orden de bajada incorrecta"
            severity error;

        report "CORRECTO: Motor bajando" severity note;

        -- Ambas señales activas: parada de seguridad.
        subiendo <= '1';
        bajando <= '1';
        wait for 10 ns;

        assert motor = "00"
            report "ERROR: No se ha detenido el motor"
            severity error;

        report "CORRECTO: Motor parado ante señales incompatibles"
            severity note;

        report "SIMULACION FINALIZADA CORRECTAMENTE"
            severity note;

        wait;

    end process;

end Simulacion;
