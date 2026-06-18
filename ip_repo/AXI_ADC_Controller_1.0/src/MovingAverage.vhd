library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MovingAverage is
    Port (
        clk      : in STD_LOGIC;
        rst      : in STD_LOGIC;
        en       : in STD_LOGIC; -- DRDY
        data_in  : in STD_LOGIC_VECTOR (11 downto 0);
        data_out : out STD_LOGIC_VECTOR (11 downto 0)
    );
end MovingAverage;

architecture Behavioral of MovingAverage is
    
    -- 1. Declaramos los 4 registros explícitamente
    -- Así aseguramos que Vivado cree 4 cajas físicas.
    signal r0 : unsigned(11 downto 0) := (others => '0');
    signal r1 : unsigned(11 downto 0) := (others => '0');
    signal r2 : unsigned(11 downto 0) := (others => '0');
    signal r3 : unsigned(11 downto 0) := (others => '0');
    
    -- Señal para la suma total (12 bits + 2 extra para el acarreo de 4 sumas)
    signal sum_total : unsigned(13 downto 0) := (others => '0');
    
    signal en_prev : std_logic := '0';

begin

    -- PROCESO SECUENCIAL: Solo mueve los datos (Desplazamiento)
    process(clk, rst)
    begin
        if rst = '1' then
            r0 <= (others => '0');
            r1 <= (others => '0');
            r2 <= (others => '0');
            r3 <= (others => '0');
            en_prev <= '0';
        elsif rising_edge(clk) then
            
            en_prev <= en;
            
            -- DETECTOR DE FLANCO (Solo movemos datos cuando llega uno nuevo)
            if (en = '1' and en_prev = '0') then
                r0 <= unsigned(data_in); -- Dato nuevo entra en r0
                r1 <= r0;                -- r0 pasa a r1
                r2 <= r1;                -- r1 pasa a r2
                r3 <= r2;                -- r2 pasa a r3
            end if;
            
        end if;
    end process;

    -- SUMA COMBINACIONAL (Fuera del proceso = Hardware puro)
    -- Sumamos lo que hay almacenado FÍSICAMENTE en los registros.
    -- Esto es imposible que falle matemáticamente.
    sum_total <= resize(r0, 14) + resize(r1, 14) + resize(r2, 14) + resize(r3, 14);
    
    -- SALIDA: Dividimos por 4 descartando los 2 bits menos significativos
    data_out <= std_logic_vector(sum_total(13 downto 2));

end Behavioral;