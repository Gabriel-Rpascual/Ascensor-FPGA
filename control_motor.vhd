library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity control_motor is
    Port (
        subiendo : in STD_LOGIC;
        bajando  : in STD_LOGIC;
        motor    : out STD_LOGIC_VECTOR(1 downto 0)
    );
end control_motor;

architecture Behavioral of control_motor is
begin

    process(subiendo, bajando)
    begin

        if subiendo = '1' and bajando = '0' then
            motor <= "01";

        elsif bajando = '1' and subiendo = '0' then
            motor <= "10";

        else
            motor <= "00";

        end if;

    end process;

end Behavioral;
