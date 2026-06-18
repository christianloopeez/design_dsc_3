----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2025 16:27:46
-- Design Name: 
-- Module Name: Prescaler - Behavioral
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

entity Prescaler is
    Port ( 
        clk         : in STD_LOGIC;
        rst         : in STD_LOGIC;
        sclk_out    : out STD_LOGIC;    -- Salida de reloj para el ADC (10 MHz)
        sample_tick : out STD_LOGIC     -- Pulso ÚNICO para habilitar la FSM
    );
end Prescaler;

architecture Behavioral of Prescaler is
    -- Contador de 0 a 9 para dividir 100MHz entre 5 = 20MHz
    signal count : integer range 0 to 5 := 0;
begin

    process(clk, rst)
    begin
        if rst = '1' then
            count <= 0;
            sclk_out <= '1'; -- El bus SPI del ADC suele estar en reposo en alto
            sample_tick <= '0';
            
        elsif rising_edge(clk) then
            sample_tick <= '0'; -- Por defecto no hay pulso
            
            -- Incremento del contador cíclico
            if count = 9 then
                count <= 0;
            else
                count <= count + 1;
            end if;

            -- Generación de la señal de reloj simétrica (5 ciclos baja, 5 ciclos alta)
            if count < 5 then
                sclk_out <= '0';
            else
                sclk_out <= '1';
            end if;

            -- Generamos el pulso de muestreo justo antes de que el sclk_out suba a '1'
            if count = 4 then
                sample_tick <= '1';
            end if;

        end if;
    end process;

end Behavioral;