----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.04.2026 16:15:30
-- Design Name: 
-- Module Name: DAC_ShiftRegister - Behavioral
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

entity DAC_ShiftRegister is
   Port (
        clk      : in  STD_LOGIC;
        rst      : in  STD_LOGIC;
        enShift  : in  STD_LOGIC;
        LoadData : in  STD_LOGIC;
        data_in  : in  STD_LOGIC_VECTOR(11 downto 0);

        DIN      : out STD_LOGIC
    );
end DAC_ShiftRegister;

architecture Behavioral of DAC_ShiftRegister is

     signal s_reg : std_logic_vector(15 downto 0) := (others => '0');

begin

    process(clk, rst)
    begin
        if rst = '1' then
            s_reg <= (others => '0');

        elsif rising_edge(clk) then

            if LoadData = '1' then
                -- 4 bits control + 12 datos
                s_reg <= "0000" & data_in;

            elsif enShift = '1' then
                s_reg <= s_reg(14 downto 0) & '0';
            end if;

        end if;
    end process;

    DIN <= s_reg(15); -- MSB primero

end Behavioral;