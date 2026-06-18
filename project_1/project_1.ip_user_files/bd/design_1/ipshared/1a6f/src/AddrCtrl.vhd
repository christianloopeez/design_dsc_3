----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2025 12:44:49
-- Design Name: 
-- Module Name: AddrCtrl - Behavioral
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

entity AddrCtrl is
    Port (
        clk   : in STD_LOGIC;
        rst   : in STD_LOGIC;
        DONE  : in STD_LOGIC;

        addr  : out STD_LOGIC_VECTOR(13 downto 0);
        START : out STD_LOGIC
    );
end AddrCtrl;

architecture Behavioral of AddrCtrl is

    -- Detector de flanco
    signal done_d : std_logic := '0';
    signal enCnt  : std_logic := '0';

    -- Contador
    signal addr_reg : unsigned(13 downto 0) := (others => '0');

    -- Registro START
    signal start_reg : std_logic := '0';

begin

    ----------------------------------------------------------------
    -- 1. DETECTOR DE FLANCO
    ----------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            done_d <= '0';
            enCnt  <= '0';

        elsif rising_edge(clk) then
            done_d <= DONE;

            if (DONE = '1' and done_d = '0') then
                enCnt <= '1';
            else
                enCnt <= '0';
            end if;
        end if;
    end process;

    ----------------------------------------------------------------
    -- 2. CONTADOR
    ----------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            addr_reg <= (others => '0');

        elsif rising_edge(clk) then
            if enCnt = '1' then
                addr_reg <= addr_reg + 1;
            end if;
        end if;
    end process;

    addr <= std_logic_vector(addr_reg);

    ----------------------------------------------------------------
    -- 3. REGISTRO START
    ----------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            start_reg <= '0';

        elsif rising_edge(clk) then
            start_reg <= enCnt;
        end if;
    end process;

    START <= start_reg;

end Behavioral;