----------------------------------------------------------------------------------
-- Module Name: adc_driver - Behavioral
-- Description: Driver SPI para Pmod AD1 (AD7476A)
--              Adaptado para integración AXI4-Lite
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity adc_driver is
    Port (
        -- Entradas de Sistema
        clk      : in  STD_LOGIC; -- Clock del sistema (100MHz)
        rst_n    : in  STD_LOGIC; -- Reset activo bajo
        
        -- Interfaz Interna (Hacia AXI Controller)
        start_i  : in  STD_LOGIC;                     -- Pulso de inicio
        data_o   : out STD_LOGIC_VECTOR(15 downto 0); -- Dato convertido (alineado 16 bits)
        busy_o   : out STD_LOGIC;                     -- '1' mientras convierte, '0' cuando termina
        
        -- Interfaz Física (Hacia Pines FPGA -> Pmod)
        spi_cs_n : out STD_LOGIC; -- Chip Select (Activo bajo)
        spi_sclk : out STD_LOGIC; -- SPI Clock
        spi_miso : in  STD_LOGIC  -- Master In Slave Out (Dato del ADC)
    );
end adc_driver;

architecture Behavioral of adc_driver is

    -- Definición de estados
    type state_type is (HOLD, FPORCH, SHIFTING, BPORCH);
    signal state : state_type;

    -- Contadores y registros
    signal cnt_clk   : integer range 0 to 15 := 0; 
    signal cnt_bits  : integer range 0 to 16 := 0; 
    signal shift_reg : std_logic_vector(15 downto 0) := (others => '0');
    
    -- Señales internas
    signal sclk_int : std_logic := '1'; 

begin

    -- Lógica de Salida del estado Busy
    -- Está ocupado si NO está en estado de espera (HOLD)
    busy_o <= '0' when state = HOLD else '1';

    process(clk, rst_n)
    begin
        if rst_n = '0' then
            state <= HOLD;
            spi_cs_n <= '1';
            sclk_int <= '1';
            cnt_bits <= 0;
            data_o   <= (others => '0');
            
        elsif rising_edge(clk) then
            
            case state is
                -- 1. Estado HOLD (Espera)
                when HOLD =>
                    spi_cs_n <= '1';
                    cnt_bits <= 0;
                    sclk_int <= '1'; 
                    
                    if start_i = '1' then
                        state <= FPORCH;
                        cnt_clk <= 0;
                    end if;

                -- 2. Estado FPORCH (Front Porch)
                -- Bajamos CS y esperamos un poco antes de empezar el reloj
                when FPORCH =>
                    spi_cs_n <= '0';
                    
                    if cnt_clk < 3 then
                        cnt_clk <= cnt_clk + 1;
                    else
                        state <= SHIFTING;
                        cnt_clk <= 0;
                        sclk_int <= '1'; 
                    end if;

                -- 3. Estado SHIFTING (Lectura de bits SPI)
                when SHIFTING =>
                    spi_cs_n <= '0';
                    
                    -- Generación de SCLK (100MHz / 10 = 10MHz aprox)
                    if cnt_clk < 4 then 
                        sclk_int <= '1';    -- SCLK Alto
                        cnt_clk <= cnt_clk + 1;
                    elsif cnt_clk < 9 then 
                        sclk_int <= '0';    -- SCLK Bajo
                        cnt_clk <= cnt_clk + 1;
                    else
                        cnt_clk <= 0;
                        -- Sampling en el flanco de subida del siguiente ciclo
                        -- (El ADC cambia datos en flanco de bajada, FPGA lee en subida o previo)
                        shift_reg <= shift_reg(14 downto 0) & spi_miso;
                        cnt_bits <= cnt_bits + 1;
                    end if;

                    -- Condición de salida: 16 bits leídos
                    if cnt_bits = 16 then
                        state <= BPORCH;
                        cnt_clk <= 0;
                    end if;

                -- 4. Estado BPORCH (Back Porch)
                when BPORCH =>
                    spi_cs_n <= '0';
                    sclk_int <= '1'; -- Paramos reloj
                    
                    -- Actualizamos el dato de salida
                    -- El Pmod AD1 manda 4 ceros + 12 bits de datos.
                    -- shift_reg tiene [0000_D11_..._D0]
                    -- Asignamos los 16 bits completos para que el software los interprete
                    data_o <= shift_reg; 
                    
                    -- Breve espera y fin
                    if cnt_clk < 1 then
                        cnt_clk <= cnt_clk + 1;
                    else
                        state <= HOLD; -- Volver a reposo
                        spi_cs_n <= '1';
                    end if;

            end case;
        end if;
    end process;

    spi_sclk <= sclk_int;

end Behavioral;