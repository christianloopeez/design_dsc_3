library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MAV_Calc is
    Port ( 
        clk         : in STD_LOGIC;
        rst         : in STD_LOGIC;
        new_sample  : in STD_LOGIC;
        data_in     : in STD_LOGIC_VECTOR(11 downto 0);
        
        -- Interfaz con la RAM
        ram_addr    : out STD_LOGIC_VECTOR(9 downto 0);
        ram_din     : out STD_LOGIC_VECTOR(11 downto 0);
        ram_we      : out STD_LOGIC;
        ram_dout    : in  STD_LOGIC_VECTOR(11 downto 0); -- Lo que leemos de la RAM
        
        -- Salidas al exterior
        mav_out     : out STD_LOGIC_VECTOR(11 downto 0);
        ready       : out STD_LOGIC
    );
end MAV_Calc;

architecture Behavioral of MAV_Calc is

    -- Acumulador de 22 bits (12 datos + 10 ventana)
    signal accumulator : unsigned(21 downto 0) := (others => '0');
    signal ptr : unsigned(9 downto 0) := (others => '0');
    
    -- Registro temporal para guardar el dato nuevo mientras esperamos a la RAM
    signal data_in_reg : unsigned(11 downto 0);
    
    -- Máquina de estados para secuenciar lectura/escritura
    type state_type is (IDLE, READ_WAIT, CALC_WRITE);
    signal state : state_type := IDLE;

begin

    process(clk, rst)
    begin
        if rst = '1' then
            accumulator <= (others => '0');
            ptr <= (others => '0');
            state <= IDLE;
            ram_we <= '0';
            ready <= '0';
        elsif rising_edge(clk) then
            
            -- Por defecto
            ram_we <= '0'; 
            ready <= '0';

            case state is
                when IDLE =>
                    if new_sample = '1' then
                        -- 1. Guardamos el dato nuevo
                        data_in_reg <= unsigned(data_in);
                        -- 2. Ponemos la dirección de memoria a leer
                        ram_addr <= std_logic_vector(ptr);
                        -- 3. Vamos a esperar a que la RAM responda
                        state <= READ_WAIT;
                    end if;

                when READ_WAIT =>
                    -- La RAM tarda 1 ciclo en sacar el dato (Latencia de BRAM).
                    -- Aquí no hacemos nada, solo esperamos ese ciclo.
                    state <= CALC_WRITE;

                when CALC_WRITE =>
                    -- AQUI YA TENEMOS EL DATO VIEJO EN 'ram_dout'
                    
                    -- 1. Actualizamos Acumulador: + Nuevo - Viejo
                    accumulator <= accumulator + data_in_reg - unsigned(ram_dout);
                    
                    -- 2. Escribimos el dato Nuevo en la MISMA dirección (Sobrescribir)
                    ram_din  <= std_logic_vector(data_in_reg);
                    ram_addr <= std_logic_vector(ptr); -- Aseguramos dirección
                    ram_we   <= '1';                   -- ¡Orden de escribir!
                    
                    -- 3. Avanzamos el puntero (Circular)
                    ptr <= ptr + 1; -- Al ser unsigned(9 downto 0) da la vuelta solo al pasar 1023
                    
                    -- 4. Avisamos que hemos terminado
                    ready <= '1';
                    state <= IDLE;
                    
            end case;
        end if;
    end process;

    -- Salida: Dividir por 1024 (Shift right 10 bits)
    mav_out <= std_logic_vector(accumulator(21 downto 10));

end Behavioral;