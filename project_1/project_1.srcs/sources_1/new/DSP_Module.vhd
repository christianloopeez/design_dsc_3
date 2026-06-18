----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 14:14:50
-- Design Name: 
-- Module Name: DSP_Module - Behavioral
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

entity DSP_Module is
    Port ( 
        clk         : in  STD_LOGIC;
        nRST        : in  STD_LOGIC;
        sample_in   : in  STD_LOGIC_VECTOR (11 downto 0); -- Dato del ADC
        sample_rdy  : in  STD_LOGIC;                      -- Pulso de "Dato Nuevo"
        result_mav  : out STD_LOGIC_VECTOR (11 downto 0); -- Salida MAV
        result_freq : out STD_LOGIC_VECTOR (31 downto 0)  -- Salida Periodo (ciclos)
    );
end DSP_Module;

architecture Behavioral of DSP_Module is

    -- Acumulador para MAV (Media Móvil)
    -- Sumaremos 1024 muestras. 12 bits * 1024 = 22 bits necesarios. Usamos 32.
    signal accumulator : unsigned(31 downto 0) := (others => '0');
    signal sample_cnt  : integer range 0 to 1023 := 0;
    signal mav_internal: std_logic_vector(11 downto 0) := (others => '0');

    -- Señales para Frecuencia
    constant THRESHOLD : unsigned(11 downto 0) := to_unsigned(2048, 12); -- Mitad de 4096
    signal prev_sample : unsigned(11 downto 0) := (others => '0');
    signal curr_sample : unsigned(11 downto 0) := (others => '0');
    
    signal period_counter : unsigned(31 downto 0) := (others => '0');
    signal latched_period : std_logic_vector(31 downto 0) := (others => '0');

begin

    process(clk, nRST)
    begin
        if nRST = '0' then
            accumulator <= (others => '0');
            sample_cnt <= 0;
            mav_internal <= (others => '0');
            period_counter <= (others => '0');
            latched_period <= (others => '0');
            prev_sample <= (others => '0');
            curr_sample <= (others => '0');
        elsif rising_edge(clk) then
            
            period_counter <= period_counter + 1; -- El tiempo siempre pasa
            
            if sample_rdy = '1' then
                curr_sample <= unsigned(sample_in);
                prev_sample <= curr_sample;
                
                -- 1. DETECTOR DE CRUCE POR CERO (Subida)
                -- Si antes estábamos abajo (<2048) y ahora arriba (>=2048)
                if (prev_sample < THRESHOLD) and (curr_sample >= THRESHOLD) then
                    latched_period <= std_logic_vector(period_counter);
                    period_counter <= (others => '0'); -- Reset contador
                end if;
                
                -- 2. CÁLCULO DE MAV (Acumular y Dividir)
                if sample_cnt = 1023 then
                    -- Fin de ventana. Dividimos por 1024 (Shift Right 10 bits)
                    mav_internal <= std_logic_vector(accumulator(21 downto 10));
                    
                    accumulator <= (others => '0');
                    accumulator <= accumulator + unsigned(sample_in); -- No perder la muestra actual
                    sample_cnt <= 0;
                else
                    accumulator <= accumulator + unsigned(sample_in);
                    sample_cnt <= sample_cnt + 1;
                end if;
            end if;
        end if;
    end process;

    result_mav  <= mav_internal;
    result_freq <= latched_period;

end Behavioral;
