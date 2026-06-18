library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MAV is
    Port ( 
        clk            : in  STD_LOGIC;
        rst            : in  STD_LOGIC;
        new_sample     : in  STD_LOGIC;
        data_in        : in  STD_LOGIC_VECTOR (11 downto 0);
        mav_out        : out STD_LOGIC_VECTOR (11 downto 0);
        new_data_ready : out STD_LOGIC 
    );
end MAV;

architecture Structural of MAV is

    -- Declaramos los componentes
    component RAM_Block is
        Port ( clk : in STD_LOGIC; we : in STD_LOGIC; addr : in STD_LOGIC_VECTOR(9 downto 0); 
               din : in STD_LOGIC_VECTOR(11 downto 0); dout : out STD_LOGIC_VECTOR(11 downto 0));
    end component;

    component MAV_Calc is
        Port ( clk : in STD_LOGIC; rst : in STD_LOGIC; new_sample : in STD_LOGIC; data_in : in STD_LOGIC_VECTOR(11 downto 0);
               ram_addr : out STD_LOGIC_VECTOR(9 downto 0); ram_din : out STD_LOGIC_VECTOR(11 downto 0); ram_we : out STD_LOGIC; ram_dout : in STD_LOGIC_VECTOR(11 downto 0);
               mav_out : out STD_LOGIC_VECTOR(11 downto 0); ready : out STD_LOGIC);
    end component;

    -- Señales internas para conectarlos
    signal s_ram_addr : STD_LOGIC_VECTOR(9 downto 0);
    signal s_ram_din, s_ram_dout : STD_LOGIC_VECTOR(11 downto 0);
    signal s_ram_we : STD_LOGIC;

begin

    -- Instancia de la Memoria
    Memoria : RAM_Block
    port map (
        clk  => clk,
        we   => s_ram_we,
        addr => s_ram_addr,
        din  => s_ram_din,
        dout => s_ram_dout
    );

    -- Instancia del Calculador
    Calculadora : MAV_Calc
    port map (
        clk        => clk,
        rst        => rst,
        new_sample => new_sample,
        data_in    => data_in,
        
        -- Conexiones a la RAM
        ram_addr   => s_ram_addr,
        ram_din    => s_ram_din,
        ram_we     => s_ram_we,
        ram_dout   => s_ram_dout,
        
        -- Salidas finales
        mav_out    => mav_out,
        ready      => new_data_ready
    );

end Structural;