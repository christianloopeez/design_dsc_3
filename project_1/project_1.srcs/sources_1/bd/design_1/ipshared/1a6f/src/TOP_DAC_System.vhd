----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 12:46:18
-- Design Name: 
-- Module Name: TOP_DAC_System - Behavioral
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

entity TOP_DAC_System is
    Port (
        clk100 : in STD_LOGIC;
        rst    : in STD_LOGIC;
        start  : in STD_LOGIC;

        -- RAM escritura
        we_a   : in STD_LOGIC;
        addr_a : in STD_LOGIC_VECTOR(13 downto 0);
        din_a  : in STD_LOGIC_VECTOR(11 downto 0);

        -- DAC
        CS   : out STD_LOGIC;
        SCLK : out STD_LOGIC;
        DIN  : out STD_LOGIC;

        -- DEBUG
        shiftCounter_out : out STD_LOGIC_VECTOR(3 downto 0);
        state_out        : out STD_LOGIC_VECTOR(1 downto 0);
        tick_out         : out STD_LOGIC
    );
end TOP_DAC_System;

architecture Behavioral of TOP_DAC_System is

    signal addr       : std_logic_vector(13 downto 0);
    signal data_ram   : std_logic_vector(11 downto 0);
    signal data_reg   : std_logic_vector(11 downto 0);

    signal done       : std_logic;
    signal start_addr : std_logic;
    signal start_ext  : std_logic;

begin

    ----------------------------------------------------------------
    -- START EXT
    ----------------------------------------------------------------
    start_ext <= start or start_addr;

    ----------------------------------------------------------------
    -- RAM
    ----------------------------------------------------------------
    RAM_inst : entity work.RAM_DualPort
        port map (
            clk    => clk100,
            we_a   => we_a,
            addr_a => addr_a,
            din_a  => din_a,
            addr_b => addr,
            dout_b => data_ram
        );

    ----------------------------------------------------------------
    -- REGISTRO 
    ----------------------------------------------------------------
    process(clk100)
    begin
        if rising_edge(clk100) then
            data_reg <= data_ram;
        end if;
    end process;

    ----------------------------------------------------------------
    -- ADDR CTRL 
    ----------------------------------------------------------------
    ADDR_inst : entity work.AddrCtrl
        port map (
            clk   => clk100,
            rst   => rst,
            DONE  => done,
            addr  => addr,
            START => start_addr
        );

    ----------------------------------------------------------------
    -- DAC CONTROLLER
    ----------------------------------------------------------------
    DAC_inst : entity work.DAC_Controller
        port map (
            clk100  => clk100,
            rst     => rst,
            start   => start_ext,
            data_in => data_reg,
            CS      => CS,
            SCLK    => SCLK,
            DIN     => DIN,
            DONE    => done,

            -- DEBUG
            shiftCounter_out => shiftCounter_out,
            state_out        => state_out,
            tick_out         => tick_out
        );

end Behavioral;