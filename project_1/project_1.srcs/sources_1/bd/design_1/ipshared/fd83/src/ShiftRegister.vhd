library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ShiftRegister is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           D1 : in STD_LOGIC;
           en_Shift : in STD_LOGIC; 
           CS  : in STD_LOGIC;      
           cntDato : out STD_LOGIC_vector(4 downto 0);
           DataADC : out STD_LOGIC_VECTOR (11 downto 0));
end ShiftRegister;

architecture Behavioral of ShiftRegister is
signal counter : STD_LOGIC_VECTOR (4 downto 0);
signal reg     : STD_LOGIC_VECTOR (15 downto 0);
begin
process(clk, rst)
begin
      if rst = '1' then
          reg     <= (others => '0');
          counter <= (others => '0'); 
      elsif rising_edge(clk) then
            if CS = '1' then
                counter <= (others => '0');
            elsif en_Shift = '1' then 
                reg <= reg(14 downto 0) & D1; 
                counter <= std_logic_vector(unsigned(counter) + 1);
            end if;
        end if;
end process;



DataADC <= reg(12 downto 1);
cntDato <= counter;
end Behavioral;