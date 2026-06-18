library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ADC_Controller is
    Port (
        start       : in STD_LOGIC;
        clk100      : in STD_LOGIC;  -- Ajustado a 100 MHz según especificaciones
        D1          : in STD_LOGIC;  -- Pin MISO
        rst         : in STD_LOGIC;
        
        -- Salidas Físicas
        CS          : out STD_LOGIC;
        sclk        : out STD_LOGIC; -- Renombrado de clk20 a sclk para mayor claridad
        
        -- Salidas de Datos
        DATA_OUT    : out STD_LOGIC_vector(11 downto 0); -- RAW
        
        -- Flags
        DRDY        : out std_logic
    );
end ADC_Controller;

architecture Behavioral of ADC_Controller is

    -- COMPONENTES OPTIMIZADOS 
    component Prescaler is 
        Port ( clk : in STD_LOGIC; rst : in STD_LOGIC; sclk_out : out STD_LOGIC; sample_tick : out STD_LOGIC); 
    end component;
    
    component ShiftRegister is 
        Port ( clk : in STD_LOGIC; rst : in STD_LOGIC; D1 : in STD_LOGIC; en_Shift : in STD_LOGIC; CS : in STD_LOGIC; cntDato : out STD_LOGIC_vector(4 downto 0); DataADC : out STD_LOGIC_VECTOR (11 downto 0)); 
    end component;
    
    component FSM is 
        Port ( start : in STD_LOGIC; cntDato : in STD_LOGIC_VECTOR(4 downto 0); clk : in STD_LOGIC; rst : in STD_LOGIC; sample_tick : in STD_LOGIC; CS : out STD_LOGIC; en_Shift : out STD_LOGIC; DRDY : out STD_LOGIC; rst_cnt : out STD_LOGIC); 
    end component;

    -- Señales internas
    signal tick_int, cs_int, en_shift_int, s_DRDY : std_logic;
    signal cnt_Dato   : STD_LOGIC_VECTOR (4 downto 0);
    signal s_DATA_RAW : STD_LOGIC_VECTOR (11 downto 0);
    
    -- Máquina de Control General (Tu lógica para proteger el START)
    signal internal_start : std_logic := '0';
    type state_type is (S_IDLE, S_ACQUIRING, S_WAIT_CLEAR);
    signal state : state_type := S_IDLE;

begin

    -- Máquina de Control General
    process(clk100, rst)
    begin
        if rst = '1' then 
            state <= S_IDLE; 
            internal_start <= '0';
        elsif rising_edge(clk100) then
            case state is
                when S_IDLE =>
                    internal_start <= '0';
                    if start = '1' then 
                        state <= S_ACQUIRING; 
                    end if;
                    
                when S_ACQUIRING =>
                    internal_start <= '1';
                    if s_DRDY = '1' then 
                        state <= S_WAIT_CLEAR; 
                        internal_start <= '0'; 
                    end if;
                    
                when S_WAIT_CLEAR =>
                    internal_start <= '0';
                    if start = '0' then 
                        state <= S_IDLE; 
                    end if;
            end case;
        end if;
    end process;

    -- INSTANCIAS DE TUS MÓDULOS
    PSC_ADC : Prescaler 
        port map (clk => clk100, rst => rst, sclk_out => sclk, sample_tick => tick_int);
        
    FSM_ADC : FSM 
        port map (start => internal_start, cntDato => cnt_Dato, clk => clk100, rst => rst, sample_tick => tick_int, CS => cs_int, en_Shift => en_shift_int, DRDY => s_DRDY, rst_cnt => open);
        
    ShiftReg_ADC : ShiftRegister 
        port map (clk => clk100, rst => rst, D1 => D1, en_shift => en_shift_int, cntDato => cnt_Dato, DataADC => s_DATA_RAW, CS => cs_int);

    -- Conexionado a las salidas físicas
    DATA_OUT <= s_DATA_RAW;
    CS       <= cs_int;
    DRDY     <= s_DRDY;

end Behavioral;