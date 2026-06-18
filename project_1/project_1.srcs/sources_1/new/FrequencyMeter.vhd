----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2025 21:43:57
-- Design Name: 
-- Module Name: FrequencyMeter - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity FrequencyMeter is
    Port (
        clk      : in STD_LOGIC; -- Reloj del sistema (ej: 200 MHz o 100 MHz)
        rst      : in STD_LOGIC;
        data_in  : in STD_LOGIC_VECTOR (11 downto 0); -- Señal del ADC
        freq_out : out STD_LOGIC_VECTOR (31 downto 0) -- Resultado en Hz
    );
end FrequencyMeter;

architecture Behavioral of FrequencyMeter is

    -- Constantes para histéresis (Centro ~ 2048)
    constant THRESHOLD_HIGH : integer := 2200; 
    constant THRESHOLD_LOW  : integer := 1900;
    
    -- Timer de 1 Segundo (Ajustar según tu reloj)
    -- Si tu clk200 es 200 MHz -> 200,000,000 ciclos
    constant CLK_FREQ_HZ : integer := 200000000; 
    signal timer_1s      : integer range 0 to CLK_FREQ_HZ := 0;
    
    -- Contadores de frecuencia
    signal pulse_count   : integer := 0;
    signal current_freq  : integer := 0;
    
    -- Estado de la señal (0 = Abajo, 1 = Arriba)
    signal signal_state  : std_logic := '0';

begin

    process(clk, rst)
        variable v_data : integer;
    begin
        if rst = '1' then
            timer_1s <= 0;
            pulse_count <= 0;
            current_freq <= 0;
            signal_state <= '0';
        elsif rising_edge(clk) then
            
            v_data := to_integer(unsigned(data_in));
            
            -- 1. DETECTOR DE CRUCES (Schmitt Trigger por Software)
            if signal_state = '0' then
                -- Estamos abajo, esperamos a que suba mucho
                if v_data > THRESHOLD_HIGH then
                    signal_state <= '1';       -- Cambiamos estado
                    pulse_count <= pulse_count + 1; -- ¡Contamos un ciclo!
                end if;
            else
                -- Estamos arriba, esperamos a que baje mucho
                if v_data < THRESHOLD_LOW then
                    signal_state <= '0';       -- Rearmamos para el siguiente
                end if;
            end if;
            
            -- 2. TIMER DE 1 SEGUNDO
            if timer_1s = CLK_FREQ_HZ - 1 then
                -- Ha pasado 1 segundo exacto
                current_freq <= pulse_count; -- Guardamos el resultado
                pulse_count <= 0;            -- Reiniciamos cuenta
                timer_1s <= 0;               -- Reiniciamos timer
            else
                timer_1s <= timer_1s + 1;
            end if;
            
        end if;
    end process;
    
    freq_out <= std_logic_vector(to_unsigned(current_freq, 32));

end Behavioral;
