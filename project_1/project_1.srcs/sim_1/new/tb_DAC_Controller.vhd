----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 12:39:15
-- Design Name: 
-- Module Name: tb_DAC_Controller - Behavioral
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

entity tb_DAC_Controller is
end tb_DAC_Controller;

architecture Behavioral of tb_DAC_Controller is

    ----------------------------------------------------------------
    -- SEÑALES
    ----------------------------------------------------------------
    signal start    : std_logic := '0';
    signal clk100   : std_logic := '0';
    signal rst      : std_logic := '1';
    signal data_in  : std_logic_vector(11 downto 0) := (others => '0');

    signal CS   : std_logic;
    signal sclk : std_logic;
    signal DIN  : std_logic;
    signal DONE : std_logic;

    constant clk_period : time := 10 ns;

begin

    ----------------------------------------------------------------
    -- DUT
    ----------------------------------------------------------------
    DUT: entity work.DAC_Controller
        port map (
            start   => start,
            clk100  => clk100,
            rst     => rst,
            data_in => data_in,
            CS      => CS,
            sclk    => sclk,
            DIN     => DIN,
            DONE    => DONE
        );

    ----------------------------------------------------------------
    -- CLOCK 100 MHz
    ----------------------------------------------------------------
    clk_process : process
    begin
        while true loop
            clk100 <= '0';
            wait for clk_period/2;
            clk100 <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    ----------------------------------------------------------------
    -- ESTÍMULOS
    ----------------------------------------------------------------
    stim_proc : process
    begin
        -- Reset
        rst <= '1';
        wait for 100 ns;
        rst <= '0';

        wait for 50 ns;

        ----------------------------------------------------------------
        -- PRIMER DATO
        ----------------------------------------------------------------
        data_in <= "101010101010"; -- 0xAAA
        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until DONE = '1';

        wait for 200 ns;

        ----------------------------------------------------------------
        -- SEGUNDO DATO
        ----------------------------------------------------------------
        data_in <= "010101010101"; -- 0x555
        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until DONE = '1';

        wait;
    end process;

end Behavioral;
