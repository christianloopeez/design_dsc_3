----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2025 16:29:13
-- Design Name: 
-- Module Name: ShiftRegister - Behavioral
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

entity ShiftRegister is
    Port ( 
        clk : in STD_LOGIC;
        rst : in STD_LOGIC;
        D1 : in STD_LOGIC;
        en_Shift : in STD_LOGIC;
        CS : in STD_LOGIC;
        cntDato : out STD_LOGIC_vector(4 downto 0);
        DataADC : out STD_LOGIC_VECTOR (11 downto 0)
    );
end ShiftRegister;

architecture Behavioral of ShiftRegister is

    signal s_reg : std_logic_vector(15 downto 0) := (others => '0');
    signal bit_count : unsigned(4 downto 0) := (others => '0');

begin

    process(clk, rst)
    begin
        if rst = '1' then
            s_reg <= (others => '0');
            bit_count <= (others => '0');

        elsif rising_edge(clk) then
            if CS = '1' then
                bit_count <= (others => '0');

            elsif en_Shift = '1' then
                s_reg <= s_reg(14 downto 0) & D1;
                bit_count <= bit_count + 1;
            end if;
        end if;
    end process;

    cntDato <= std_logic_vector(bit_count);

    -- Datos válidos: últimos 12 bits
    DataADC <= s_reg(11 downto 0);

end Behavioral;