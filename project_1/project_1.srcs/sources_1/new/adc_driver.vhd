----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2025 14:23:28
-- Design Name: 
-- Module Name: adc_driver - Behavioral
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

entity adc_driver is
    Port (
        clk_100mhz : in STD_LOGIC;
        reset_n    : in STD_LOGIC;
        start_in   : in STD_LOGIC;  -- Señal de inicio desde registro AXI
        sdata_in   : in STD_LOGIC;  -- MISO del Pmod AD1
        
        cs_out     : out STD_LOGIC; -- Chip Select
        sclk_out   : out STD_LOGIC; -- Serial Clock para el ADC
        data_out   : out STD_LOGIC_VECTOR(11 downto 0); -- Dato de 12 bits limpio
        drdy_out   : out STD_LOGIC  -- Data Ready
    );
end adc_driver;

architecture Behavioral of adc_driver is

    -- Definición de estados según Pag. 5 del PDF
    type state_type is (HOLD, FPORCH, SHIFTING, BPORCH);
    signal state : state_type;

    -- Contadores y registros
    signal cnt_clk   : integer range 0 to 10 := 0; -- Para generar SCLK (prescaler simple)
    signal cnt_bits  : integer range 0 to 16 := 0; -- Contador de bits leídos (hasta 16)
    signal shift_reg : std_logic_vector(15 downto 0) := (others => '0');
    
    -- Señal interna para SCLK
    signal sclk_enable : std_logic := '0';
    signal sclk_int    : std_logic := '1'; -- SPI suele ser IDLE HIGH o LOW dependiendo del modo, Pmod AD1 es modo 0 o 3.

begin

    process(clk_100mhz, reset_n)
    begin
        if reset_n = '0' then
            state <= HOLD;
            cs_out <= '1';
            sclk_int <= '1';
            drdy_out <= '0';
            cnt_bits <= 0;
            data_out <= (others => '0');
        elsif rising_edge(clk_100mhz) then
            
            case state is
                -- 1. Estado HOLD 
                when HOLD =>
                    cs_out <= '1';
                    drdy_out <= '0';
                    cnt_bits <= 0;
                    sclk_int <= '1'; -- Reposo
                    if start_in = '1' then
                        state <= FPORCH;
                        cnt_clk <= 0;
                    end if;

                -- 2. Estado FPORCH (Front Porch) 
                when FPORCH =>
                    cs_out <= '0';
                    -- Esperar 3 ciclos de 100MHz (aprox 30ns)
                    if cnt_clk < 3 then
                        cnt_clk <= cnt_clk + 1;
                    else
                        state <= SHIFTING;
                        cnt_clk <= 0; -- Reiniciar para usarlo en generación SCLK
                        sclk_int <= '1'; 
                    end if;

                -- 3. Estado SHIFTING 
                when SHIFTING =>
                    cs_out <= '0';
                    
                    -- Generación de SCLK (Ejemplo: 100MHz / 10 = 10MHz SCLK)
                    -- Necesitamos flanco de bajada y subida para SPI
                    if cnt_clk < 4 then -- Mitad del periodo
                        sclk_int <= '1';
                        cnt_clk <= cnt_clk + 1;
                    elsif cnt_clk < 9 then -- Segunda mitad
                        sclk_int <= '0';
                        cnt_clk <= cnt_clk + 1;
                    else
                        cnt_clk <= 0;
                        -- Sampling en flanco de subida (Rising Edge)
                        shift_reg <= shift_reg(14 downto 0) & sdata_in;
                        cnt_bits <= cnt_bits + 1;
                    end if;

                    -- Condición de salida: 16 bits leídos
                    if cnt_bits = 16 then
                        state <= BPORCH;
                        cnt_clk <= 0;
                    end if;

                -- 4. Estado BPORCH (Back Porch) 
                when BPORCH =>
                    cs_out <= '0';
                    sclk_int <= '1'; -- Paramos reloj
                    drdy_out <= '1'; -- ¡Dato válido!
                    
                    -- Formatear dato: El Pmod AD1 manda 4 ceros + 12 bits datos (normalmente)
                    -- Revisa el datasheet del AD7476A (chip del Pmod) para el orden exacto.
                    -- Asumimos aquí los 12 LSBs o MSBs según ajuste.
                    data_out <= shift_reg(11 downto 0); 
                    
                    -- Espera breve (1 ciclo T100MHz)
                    if cnt_clk < 1 then
                        cnt_clk <= cnt_clk + 1;
                    else
                        state <= HOLD; -- Vuelta al inicio, CS subirá a '1'
                    end if;

            end case;
        end if;
    end process;

    sclk_out <= sclk_int;

end Behavioral;