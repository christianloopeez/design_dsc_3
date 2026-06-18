library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Freq_Measurer is
    Port ( 
        clk         : in STD_LOGIC;
        rst         : in STD_LOGIC;
        new_sample  : in STD_LOGIC;                     
        data_in     : in STD_LOGIC_VECTOR(11 downto 0); -- RAW
        
        -- Salida: Periodo en muestras
        period_ticks: out STD_LOGIC_VECTOR(31 downto 0) 
    );
end Freq_Measurer;

architecture Behavioral of Freq_Measurer is

    signal contador : unsigned(31 downto 0) := (others => '0');
    signal periodo_guardado : std_logic_vector(31 downto 0) := (others => '0');
    
    type state_type is (WAIT_LOW, WAIT_HIGH);
    signal state : state_type := WAIT_LOW;
    
    -- UMBRALES FIJOS 
    -- Histeresis de 100 puntos para evitar ruido
    constant UMBRAL_ALTO : unsigned(11 downto 0) := to_unsigned(1600, 12);
    constant UMBRAL_BAJO : unsigned(11 downto 0) := to_unsigned(1500, 12);

begin

    process(clk, rst)
    begin
        if rst = '1' then
            contador <= (others => '0');
            periodo_guardado <= (others => '0');
            state <= WAIT_LOW;
            
        elsif rising_edge(clk) then
            
            if new_sample = '1' then
                
                -- Contador de seguridad
                if contador < x"FFFFFFFF" then 
                    contador <= contador + 1;
                end if;
                
                case state is
                    -- ESTADO 1: Esperamos que baje de 1500
                    when WAIT_LOW =>
                        if unsigned(data_in) < UMBRAL_BAJO then
                            state <= WAIT_HIGH; 
                        end if;
                        
                    -- ESTADO 2: Esperamos que suba de 1600
                    when WAIT_HIGH =>
                        if unsigned(data_in) > UMBRAL_ALTO then
                    
                            periodo_guardado <= std_logic_vector(contador);
                            contador <= (others => '0');
                            state <= WAIT_LOW;
                        end if;
                end case;
            end if;
        end if;
    end process;

    period_ticks <= periodo_guardado;

end Behavioral;