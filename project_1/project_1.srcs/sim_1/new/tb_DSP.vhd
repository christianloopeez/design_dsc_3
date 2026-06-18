----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 14:15:33
-- Design Name: 
-- Module Name: tb_DSP - Behavioral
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

entity tb_DSP is
-- Testbench
end tb_DSP;

architecture Behavioral of tb_DSP is

    component DSP_Module
    Port ( 
        clk         : in STD_LOGIC;
        nRST        : in STD_LOGIC;
        sample_in   : in STD_LOGIC_VECTOR (11 downto 0);
        sample_rdy  : in STD_LOGIC;
        result_mav  : out STD_LOGIC_VECTOR (11 downto 0);
        result_freq : out STD_LOGIC_VECTOR (31 downto 0)
    );
    end component;

    signal clk : std_logic := '0';
    signal nRST : std_logic := '0';
    
    -- Señales simuladas
    signal sample_in : std_logic_vector(11 downto 0) := (others => '0');
    signal sample_rdy : std_logic := '0';
    
    -- Salidas
    signal result_mav : std_logic_vector(11 downto 0);
    signal result_freq : std_logic_vector(31 downto 0);
    
    constant clk_period : time := 10 ns; -- 100 MHz System Clock

begin

    uut: DSP_Module PORT MAP (
        clk => clk,
        nRST => nRST,
        sample_in => sample_in,
        sample_rdy => sample_rdy,
        result_mav => result_mav,
        result_freq => result_freq
    );

    -- Generador de Reloj del Sistema
    clk_process :process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    -- GENERADOR DE ONDA FALSA (Simula el ADC entregando datos)
    -- Vamos a simular una onda cuadrada de 10 KHz.
    -- Frecuencia de muestreo simulada: 100 KHz (un dato cada 10 us)
    stim_proc: process
    begin		
        nRST <= '0';
        wait for 100 ns;
        nRST <= '1';
        wait for 100 ns;

        -- Bucle infinito de generación de señal
        -- Generaremos 1000 muestras
        for i in 0 to 2000 loop
            
            -- Generamos una onda Cuadrada: 
            -- 5 muestras en ALTO (3000), 5 muestras en BAJO (1000)
            -- Periodo total = 10 muestras.
            
            if (i mod 10) < 5 then
                sample_in <= std_logic_vector(to_unsigned(3000, 12)); -- Alto
            else
                sample_in <= std_logic_vector(to_unsigned(1000, 12)); -- Bajo
            end if;
            
            -- Pulso de "Dato Listo"
            sample_rdy <= '1';
            wait for clk_period; -- Dura un ciclo de reloj
            sample_rdy <= '0';
            
            -- Esperamos hasta la siguiente muestra (Simulamos 100 KHz sampling rate)
            wait for 10 us; 
            
        end loop;

        wait;
    end process;

end Behavioral;