library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Prescaler is
    Port ( clk : in STD_LOGIC;      
           rst : in STD_LOGIC;
           CS  : in STD_LOGIC; 
           clk_20 : out STD_LOGIC; 
           sample_tick : out STD_LOGIC); 
end Prescaler;

architecture Behavioral of Prescaler is
    -- Ajustamos el rango para un ciclo de 5 pulsos (0 a 4)
    signal count : integer range 0 to 4 := 0; 
    signal clk20_int : std_logic := '1'; 
begin
    process(clk, rst)
    begin
        if rst = '1' then
            count <= 0; 
            clk20_int <= '1'; 
            sample_tick <= '0';
        elsif rising_edge(clk) then
            if CS = '1' then
                count <= 0; 
                clk20_int <= '1'; 
                sample_tick <= '0';
            else
                -- Contador de 0 a 4 (Divisor por 5)
                if count = 4 then 
                    count <= 0; 
                else 
                    count <= count + 1; 
                end if;

                -- Generación de la onda de 20MHz
                -- Low durante 2 ciclos, High durante 3 ciclos
                if count < 2 then 
                    clk20_int <= '0'; 
                else 
                    clk20_int <= '1'; 
                end if;

                -- El tick de muestreo se activa en el momento óptimo 
                -- para capturar el bit antes del siguiente flanco
                if count = 1 then 
                    sample_tick <= '1'; 
                else 
                    sample_tick <= '0'; 
                end if;
            end if;
        end if;
    end process;
    
    clk_20 <= clk20_int;
end Behavioral;