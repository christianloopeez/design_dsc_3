----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 12:45:33
-- Design Name: 
-- Module Name: tb_AddrCtrl - Behavioral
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

entity tb_AddrCtrl is
-- Testbench sin puertos
end tb_AddrCtrl;

architecture Behavioral of tb_AddrCtrl is

    component AddrCtrl
    Port ( clk50 : in STD_LOGIC;
           nRST : in STD_LOGIC;
           DONE : in STD_LOGIC;
           addr_rd : out STD_LOGIC_VECTOR (13 downto 0);
           START : out STD_LOGIC);
    end component;

    signal clk50 : std_logic := '0';
    signal nRST : std_logic := '0';
    signal DONE : std_logic := '0';
    signal addr_rd : std_logic_vector(13 downto 0);
    signal START : std_logic;

    constant clk_period : time := 20 ns; -- 50 MHz

begin

    uut: AddrCtrl PORT MAP (
          clk50 => clk50,
          nRST => nRST,
          DONE => DONE,
          addr_rd => addr_rd,
          START => START
        );

    -- Reloj
    clk_process :process
    begin
        clk50 <= '0'; wait for clk_period/2;
        clk50 <= '1'; wait for clk_period/2;
    end process;

    -- Proceso de estímulos (Simulando ser el DAC)
    stim_proc: process
    begin		
        -- 1. Reset
        nRST <= '0';
        wait for 100 ns;	
        nRST <= '1';
        
        -- El AddrCtrl debería lanzar un START automático aquí (Estado 0 -> 1)
        wait for clk_period * 5; 
        
        -- BUCLE DE PRUEBA (Simulamos 3 ciclos de envío)
        for i in 1 to 3 loop
            -- a) Simulamos que el DAC está ocupado enviando datos...
            wait for 200 ns; 
            
            -- b) El DAC termina: Enviamos pulso DONE
            DONE <= '1';
            wait for clk_period; -- Pulso de un ciclo
            DONE <= '0';
            
            -- c) Esperamos ver qué hace el AddrCtrl (Debería subir START y cambiar Address)
            wait for clk_period * 2;
        end loop;

        wait;
    end process;

end Behavioral;
