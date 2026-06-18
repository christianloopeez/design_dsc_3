----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2025 20:00:28
-- Design Name: 
-- Module Name: MovingAverage - Behavioral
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

entity MovingAverage is
    Generic (
        WINDOW_SIZE_BITS : integer := 4; -- 2^4 = 16 muestras
        DATA_WIDTH       : integer := 12
    );
    Port (
        clk      : in STD_LOGIC;
        rst      : in STD_LOGIC;
        en       : in STD_LOGIC; -- Enable (usaremos el pulso de DRDY)
        data_in  : in STD_LOGIC_VECTOR (DATA_WIDTH-1 downto 0);
        data_out : out STD_LOGIC_VECTOR (DATA_WIDTH-1 downto 0)
    );
end MovingAverage;

architecture Behavioral of MovingAverage is
    
    -- Array para guardar las últimas 16 muestras
    type memory_type is array (0 to (2**WINDOW_SIZE_BITS)-1) of unsigned(DATA_WIDTH-1 downto 0);
    signal buffer_mem : memory_type := (others => (others => '0'));
    
    -- Acumulador grande para la suma (12 bits + 4 bits de ventana = 16 bits mínimo)
    signal sum : unsigned(DATA_WIDTH + WINDOW_SIZE_BITS - 1 downto 0) := (others => '0');
    signal ptr : integer range 0 to (2**WINDOW_SIZE_BITS)-1 := 0;

begin

    process(clk, rst)
    begin
        if rst = '1' then
            sum <= (others => '0');
            buffer_mem <= (others => (others => '0'));
            ptr <= 0;
            data_out <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                -- 1. Restamos el valor más antiguo que vamos a sobrescribir
                -- 2. Sumamos el nuevo valor que entra
                -- (Esto es mucho más rápido que sumar todo el array cada vez)
                sum <= sum - buffer_mem(ptr) + unsigned(data_in);
                
                -- 3. Guardamos el nuevo valor en el buffer
                buffer_mem(ptr) <= unsigned(data_in);
                
                -- 4. Avanzamos el puntero circular
                if ptr = (2**WINDOW_SIZE_BITS)-1 then
                    ptr <= 0;
                else
                    ptr <= ptr + 1;
                end if;
            end if;
            
            -- DIVISIÓN POR 16 (Es gratis en hardware: quitar los 4 últimos bits)
            -- Asignamos los bits superiores directamente a la salida.
            data_out <= std_logic_vector(sum(DATA_WIDTH + WINDOW_SIZE_BITS - 1 downto WINDOW_SIZE_BITS));
        end if;
    end process;

end Behavioral;