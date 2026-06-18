----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2025 16:28:32
-- Design Name: 
-- Module Name: contador - Behavioral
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

entity contador is
    generic( N_BITS : integer := 5 );
    Port ( 
        clk : in STD_LOGIC;
        rst : in STD_LOGIC;
        en : in STD_LOGIC;
        cuenta : out STD_LOGIC_VECTOR (N_BITS-1 downto 0)
    );
end contador;

architecture Behavioral of contador is
    signal count_int : unsigned(N_BITS-1 downto 0) := (others => '0');
begin
    process(clk, rst)
    begin
        if rst = '1' then
            count_int <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                count_int <= count_int + 1;
            end if;
        end if;
    end process;
    
    cuenta <= std_logic_vector(count_int);
end Behavioral;
