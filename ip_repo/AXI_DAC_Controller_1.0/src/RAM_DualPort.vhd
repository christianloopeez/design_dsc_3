library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RAM_DualPort is
    Port ( 
        clk     : in  STD_LOGIC;
        
        -- PUERTO : Escritura
        we_a    : in  STD_LOGIC;
        addr_a  : in  STD_LOGIC_VECTOR (13 downto 0);
        din_a   : in  STD_LOGIC_VECTOR (11 downto 0);
        
        -- PUERTO : Lectura
        addr_b  : in  STD_LOGIC_VECTOR (13 downto 0);
        dout_b  : out STD_LOGIC_VECTOR (11 downto 0)
    );
end RAM_DualPort;

architecture Behavioral of RAM_DualPort is

    type ram_type is array (0 to 16383) of std_logic_vector(11 downto 0);
    signal RAM : ram_type;

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if we_a = '1' then
                RAM(to_integer(unsigned(addr_a))) <= din_a;
            end if;

            dout_b <= RAM(to_integer(unsigned(addr_b)));

        end if;
    end process;

end Behavioral;