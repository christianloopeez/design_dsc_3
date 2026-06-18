----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.04.2026 16:54:51
-- Design Name: 
-- Module Name: tb_TOP_DAC_System - Behavioral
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

entity tb_TOP_DAC_System is
end tb_TOP_DAC_System;

architecture Behavioral of tb_TOP_DAC_System is

    component TOP_DAC_System
        Port (
            clk100    : in  STD_LOGIC;
            rst       : in  STD_LOGIC;
            start     : in  STD_LOGIC;
            we_a      : in  STD_LOGIC;
            addr_a    : in  STD_LOGIC_VECTOR (13 downto 0);
            din_a     : in  STD_LOGIC_VECTOR (11 downto 0);
            CS        : out STD_LOGIC;
            SCLK      : out STD_LOGIC;
            DIN       : out STD_LOGIC
        );
    end component;

    signal clk100 : STD_LOGIC := '0';
    signal rst    : STD_LOGIC := '1';
    signal start  : STD_LOGIC := '0';
    signal we_a   : STD_LOGIC := '0';
    signal addr_a : STD_LOGIC_VECTOR(13 downto 0) := (others => '0');
    signal din_a  : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');

    signal CS   : STD_LOGIC;
    signal SCLK : STD_LOGIC;
    signal DIN  : STD_LOGIC;

    constant clk_period : time := 10 ns;

begin

    uut: TOP_DAC_System
        port map (
            clk100 => clk100,
            rst    => rst,
            start  => start,
            we_a   => we_a,
            addr_a => addr_a,
            din_a  => din_a,
            CS     => CS,
            SCLK   => SCLK,
            DIN    => DIN
        );

    -- CLOCK
    clk_process : process
    begin
        while true loop
            clk100 <= '0';
            wait for clk_period/2;
            clk100 <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    -- ESTÍMULOS
    stim_proc: process
    begin
        --------------------------------------------------
        -- RESET
        --------------------------------------------------
        rst <= '1';
        wait for 50 ns;
        rst <= '0';

        --------------------------------------------------
        -- FASE 1: ESCRITURA EN RAM
        --------------------------------------------------
        we_a <= '1';

        for i in 0 to 15 loop
            addr_a <= std_logic_vector(to_unsigned(i,14));
            din_a  <= std_logic_vector(to_unsigned(i*10 + 5,12));
            wait for clk_period;
        end loop;

        we_a <= '0';  -- IMPORTANTE: parar escritura

        --------------------------------------------------
        -- FASE 2: ARRANQUE DEL SISTEMA
        --------------------------------------------------
        wait for 50 ns;

        start <= '1';
        wait for clk_period;
        start <= '0';

        --------------------------------------------------
        -- FASE 3: SISTEMA AUTÓNOMO
        --------------------------------------------------
        wait for 5000 ns;

        wait;
    end process;

end Behavioral;