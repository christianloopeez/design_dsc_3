library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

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
                -- Añade los 4 bits de control (0000) delante del dato
                s_reg <= "0000" & data_in;
                
            elsif enShift = '1' then
                -- Desplaza un bit hacia la izquierda
                s_reg <= s_reg(14 downto 0) & '0';
            end if;
            
        end if;
    end process;

    -- Saca el bit más significativo al pin físico
    DIN <= s_reg(15);
    
end Behavioral;