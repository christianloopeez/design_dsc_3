library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RAM_Block is
    Port ( 
        clk  : in STD_LOGIC;
        we   : in STD_LOGIC;                      -- Write Enable
        addr : in STD_LOGIC_VECTOR(9 downto 0);   -- 1024 direcciones (10 bits)
        din  : in STD_LOGIC_VECTOR(11 downto 0);  -- Dato entrada
        dout : out STD_LOGIC_VECTOR(11 downto 0)  -- Dato salida
    );
end RAM_Block;

architecture Behavioral of RAM_Block is
    -- Definimos el array de memoria (1024 x 12 bits)
    type ram_type is array (0 to 1023) of std_logic_vector(11 downto 0);
    signal RAM : ram_type := (others => (others => '0'));
begin

    process(clk)
    begin
        if rising_edge(clk) then
            -- Escritura síncrona
            if we = '1' then
                RAM(to_integer(unsigned(addr))) <= din;
            end if;
            
            -- Lectura síncrona (Esto infiere Block RAM BRAM)
            dout <= RAM(to_integer(unsigned(addr)));
        end if;
    end process;

end Behavioral;