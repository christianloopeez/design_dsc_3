----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 12:46:47
-- Design Name: 
-- Module Name: tb_System - Behavioral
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

entity tb_System is
-- Sin puertos
end tb_System;

architecture Behavioral of tb_System is

    component TOP_DAC_System
    Port ( clk50 : in STD_LOGIC;
           nRST : in STD_LOGIC;
           START_EXT : in STD_LOGIC; -- Nuevo puerto en el componente
           we_in : in STD_LOGIC;
           addr_in : in STD_LOGIC_VECTOR (13 downto 0);
           data_in : in STD_LOGIC_VECTOR (11 downto 0);
           nSYNC : out STD_LOGIC;
           D1 : out STD_LOGIC;
           CLK_OUT : out STD_LOGIC);
    end component;

    -- Señales
    signal START_EXT : std_logic := '0'; -- Nueva señal

    -- Señales
    signal clk50 : std_logic := '0';
    signal nRST : std_logic := '0';
    signal we_in : std_logic := '0';
    signal addr_in : std_logic_vector(13 downto 0) := (others => '0');
    signal data_in : std_logic_vector(11 downto 0) := (others => '0');
    
    -- Salidas a observar
    signal nSYNC : std_logic;
    signal D1 : std_logic;
    signal CLK_OUT : std_logic;

    constant clk_period : time := 20 ns; -- 50 MHz

begin

    uut: TOP_DAC_System PORT MAP (
          clk50 => clk50,
          nRST => nRST,
          START_EXT => START_EXT, -- Conectamos
          we_in => we_in,
          addr_in => addr_in,
          data_in => data_in,
          nSYNC => nSYNC,
          D1 => D1,
          CLK_OUT => CLK_OUT
        );

    clk_process :process
    begin
        clk50 <= '0'; wait for clk_period/2;
        clk50 <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin		
        -- 1. Reset
        nRST <= '0';
        wait for 100 ns;	
        nRST <= '1';
        
        -- 2. CARGAR MEMORIA
        we_in <= '1';
        
        -- DATO 0: 0xFFF (Todo '1's) -> 1111 1111 1111
        -- Verás la línea D1 arriba todo el rato.
        addr_in <= std_logic_vector(to_unsigned(0, 14));
        data_in <= x"FFF"; 
        wait for clk_period;

        -- DATO 1: 0xAAA (Alternado) -> 1010 1010 1010
        -- Verás una onda cuadrada perfecta (arriba, abajo, arriba, abajo...)
        addr_in <= std_logic_vector(to_unsigned(1, 14));
        data_in <= x"AAA"; 
        wait for clk_period;

        -- DATO 2: 0x555 (Alternado inverso) -> 0101 0101 0101
        -- Justo lo contrario al anterior (abajo, arriba, abajo, arriba...)
        addr_in <= std_logic_vector(to_unsigned(2, 14));
        data_in <= x"555"; 
        wait for clk_period;

        -- DATO 3: 0xF00 (Mitad y Mitad) -> 1111 0000 0000
        -- Verás la línea arriba la primera mitad y abajo la segunda.
        addr_in <= std_logic_vector(to_unsigned(3, 14));
        data_in <= x"F00"; 
        wait for clk_period;
        
        we_in <= '0'; -- Fin de escritura
        
        -- Esperamos un poco...
        wait for 100 ns; 
        
        -- >>>>>> KICKSTART <<<<<<
        START_EXT <= '1';
        wait for clk_period * 2; 
        START_EXT <= '0';
        
        -- Simular tiempo suficiente para ver pasar los 4 datos
        wait for 10000 ns;

        wait;
    end process;
end Behavioral;
