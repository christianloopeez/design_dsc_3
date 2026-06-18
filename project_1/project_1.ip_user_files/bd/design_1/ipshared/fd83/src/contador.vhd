library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity contador is 
    generic( N_BITS : integer := 5 );
    Port ( 
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           en  : in STD_LOGIC;
           cuenta : out STD_LOGIC_VECTOR (N_BITS-1 downto 0)
    );
end contador;

architecture Behavioral of contador is
    signal cuenta_i : unsigned(N_BITS-1 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                cuenta_i <= (others => '0'); 
            elsif en = '1' then
                cuenta_i <= cuenta_i + 1;
            end if;
        end if;
    end process;
    cuenta <= std_logic_vector(cuenta_i);
end Behavioral;