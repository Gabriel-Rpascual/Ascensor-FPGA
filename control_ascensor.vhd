library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Séptima parte programada

entity control_ascensor is
    generic (
        G_TICKS_5S : positive := 500000000;
        G_DEBOUNCE_CYCLES : positive := 2000000
    );
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;
        botones      : in  STD_LOGIC_VECTOR(3 downto 0);

        motor        : out STD_LOGIC_VECTOR(1 downto 0);
        puerta       : out STD_LOGIC;
        piso_actual  : out STD_LOGIC_VECTOR(1 downto 0)
    );
end control_ascensor;

architecture Structural of control_ascensor is

    -- Señales internas.
    signal pulsos : STD_LOGIC_VECTOR(3 downto 0);

    signal destino : STD_LOGIC_VECTOR(1 downto 0);
    signal destino_valido : STD_LOGIC;

    signal subiendo : STD_LOGIC;
    signal bajando : STD_LOGIC;
    signal puerta_abierta : STD_LOGIC;
    signal moviendo : STD_LOGIC;

    signal habilitar_temporizador : STD_LOGIC;
    signal fin_tramo : STD_LOGIC;

begin

    -- 1. Detector de botones.
    U1: entity work.detector_botones
        generic map (
            G_DEBOUNCE_CYCLES => G_DEBOUNCE_CYCLES
        )
        port map (
            clk => clk,
            reset => reset,
            botones => botones,
            pulsos => pulsos
        );

    -- 2. Memoria del destino.
    U2: entity work.memoria_destino
        port map (
            clk => clk,
            reset => reset,
            pulsos => pulsos,
            ocupado => moviendo,
            destino => destino,
            valido => destino_valido
        );

    -- 3. Temporizador de desplazamiento.
    U3: entity work.temporizador
        generic map (
            G_TICKS_5S => G_TICKS_5S
        )
        port map (
            clk => clk,
            reset => reset,
            habilitar => habilitar_temporizador,
            fin => fin_tramo
        );

    -- 4. Máquina de estados.
    U4: entity work.gestion_estados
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

    -- 5. Control del motor.
    U5: entity work.control_motor
        port map (
            subiendo => subiendo,
            bajando => bajando,
            motor => motor
        );

    -- 6. Control de la puerta.
    U6: entity work.control_puerta
        port map (
            puerta_abierta => puerta_abierta,
            puerta => puerta
        );

end Structural;
