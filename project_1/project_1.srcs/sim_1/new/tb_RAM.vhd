----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 12:44:05
-- Design Name: 
-- Module Name: tb_RAM - Behavioral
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

entity tb_RAM is
-- Testbench sin puertos
end tb_RAM;

architecture Behavioral of tb_RAM is

    component RAM_DualPort
    Port ( clk : in STD_LOGIC;
           we_a : in STD_LOGIC;
           addr_a : in STD_LOGIC_VECTOR (13 downto 0);
           din_a : in STD_LOGIC_VECTOR (11 downto 0);
           addr_b : in STD_LOGIC_VECTOR (13 downto 0);
           dout_b : out STD_LOGIC_VECTOR (11 downto 0));
    end component;

    -- Señales
    signal clk : std_logic := '0';
    signal we_a : std_logic := '0';
    signal addr_a : std_logic_vector(13 downto 0) := (others => '0');
    signal din_a : std_logic_vector(11 downto 0) := (others => '0');
    signal addr_b : std_logic_vector(13 downto 0) := (others => '0');
    signal dout_b : std_logic_vector(11 downto 0);
    
    constant clk_period : time := 10 ns; -- 100 MHz

begin

    uut: RAM_DualPort PORT MAP (
          clk => clk,
          we_a => we_a,
          addr_a => addr_a,
          din_a => din_a,
          addr_b => addr_b,
          dout_b => dout_b
        );

    -- Reloj
    clk_process :process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    -- Estímulos
    stim_proc: process
    begin		
        wait for 100 ns;	

        -- 1. ESCRITURA: Llenamos las primeras 3 posiciones
        we_a <= '1';
        
        -- Dir 0 -> Dato 0x111
        addr_a <= std_logic_vector(to_unsigned(0, 14));
        din_a  <= x"111";
        wait for clk_period;
        
        -- Dir 1 -> Dato 0x222
        addr_a <= std_logic_vector(to_unsigned(1, 14));
        din_a  <= x"222";
        wait for clk_period;
        
        -- Dir 2 -> Dato 0x333
        addr_a <= std_logic_vector(to_unsigned(2, 14));
        din_a  <= x"333";
        wait for clk_period;
        
        we_a <= '0'; -- Dejamos de escribir
        
        wait for 50 ns;
        
        -- 2. LECTURA: Leemos para verificar
        -- Leemos Dir 0
        addr_b <= std_logic_vector(to_unsigned(0, 14));
        wait for clk_period; -- BRAM tarda 1 ciclo en sacar dato
        -- Aquí dout_b debería ser 0x111
        
        -- Leemos Dir 1
        addr_b <= std_logic_vector(to_unsigned(1, 14));
        wait for clk_period;
        -- Aquí dout_b debería ser 0x222
        
        -- Leemos Dir 500 (No escrita, debería ser 0)
        addr_b <= std_logic_vector(to_unsigned(500, 14));
        wait for clk_period;

        wait;
    end process;

end Behavioral;
