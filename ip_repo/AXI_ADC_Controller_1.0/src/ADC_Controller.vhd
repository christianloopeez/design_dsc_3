library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ADC_Controller is
    Port (
        start      : in STD_LOGIC;
        clk100     : in STD_LOGIC;  
        D1         : in STD_LOGIC;
        rst        : in STD_LOGIC;
        CS         : out STD_LOGIC;
        DRDY       : out std_logic;
        sclk       : out STD_LOGIC; 
        
        DATA_OUT   : out STD_LOGIC_vector(11 downto 0); 
        MAV_OUT    : out STD_LOGIC_vector(11 downto 0); 
        FIR_OUT    : out STD_LOGIC_vector(11 downto 0); 
        MAV_READY  : out std_logic;
        PERIOD_OUT : out STD_LOGIC_VECTOR(31 downto 0);
        filter_config : in STD_LOGIC 
    );
end ADC_Controller;

architecture Behavioral of ADC_Controller is

    
    component Prescaler is 
        Port ( clk : in STD_LOGIC; rst : in STD_LOGIC; CS : in STD_LOGIC; clk_20 : out STD_LOGIC; sample_tick : out STD_LOGIC); 
    end component;

    component contador is 
        generic( N_BITS : integer := 5 );
        Port ( clk : in STD_LOGIC; rst : in STD_LOGIC; en : in STD_LOGIC; cuenta : out STD_LOGIC_VECTOR (N_BITS-1 downto 0));
    end component;
    
    component FSM is 
        Port ( start : in STD_LOGIC; cnt : in STD_LOGIC_VECTOR (4 downto 0); cntDato : in STD_LOGIC_VECTOR (4 downto 0); clk : in STD_LOGIC; rst : in STD_LOGIC; sample_tick : in STD_LOGIC; CS : out STD_LOGIC; en_cnt : out STD_LOGIC; en_Shift : out STD_LOGIC; DRDY : out STD_LOGIC; rst_cnt : out STD_LOGIC);
    end component;

    component ShiftRegister is
        Port ( clk : in STD_LOGIC; rst : in STD_LOGIC; D1 : in STD_LOGIC; en_Shift : in STD_LOGIC; CS : in STD_LOGIC; cntDato : out STD_LOGIC_vector(4 downto 0); DataADC : out STD_LOGIC_VECTOR (11 downto 0));
    end component;
    
    signal sample_tick, en_cnt, CS_ADC, s_DRDY : std_logic;
    signal cnt, cnt_Dato : STD_LOGIC_VECTOR (4 downto 0);
    signal en_Shift, rst_cnt : std_logic;
    signal s_DATA_RAW      : STD_LOGIC_VECTOR (11 downto 0);
    signal internal_start_fsm : std_logic := '0';
    
    type control_state_type is (S_IDLE, S_ACQUIRING, S_WAIT_USER_CLEAR);
    signal state : control_state_type := S_IDLE;

begin

    process(clk100, rst)
    begin
        if rst = '1' then
            state <= S_IDLE;
            internal_start_fsm <= '0';
        elsif rising_edge(clk100) then
            case state is
                when S_IDLE =>
                    internal_start_fsm <= '0';
                    if start = '1' then
                        state <= S_ACQUIRING;
                    end if;
                when S_ACQUIRING =>
                    internal_start_fsm <= '1';
                    if s_DRDY = '1' then
                        state <= S_WAIT_USER_CLEAR;
                        internal_start_fsm <= '0'; 
                    end if;
                when S_WAIT_USER_CLEAR =>
                    internal_start_fsm <= '0';
                    if start = '0' then
                        state <= S_IDLE;
                    end if;
            end case;
        end if;
    end process;
    
    
    PSC_ADC : Prescaler 
        port map (clk => clk100, rst => rst, CS => CS_ADC, clk_20 => sclk, sample_tick => sample_tick);
        
    Contador_ADC : contador
        port map (clk => clk100, rst => rst_cnt, en => en_cnt, cuenta => cnt);
        
    FSM_ADC : FSM
        port map (start => internal_start_fsm, cnt => cnt, cntdato => cnt_Dato, clk => clk100, rst => rst, sample_tick => sample_tick,
            CS => CS_ADC, en_cnt => en_cnt, en_Shift => en_Shift, DRDY => s_DRDY, rst_cnt => rst_cnt);
            
    ShiftRegister_ADC : ShiftRegister
        port map (clk => clk100, rst => rst, D1 => D1, en_shift => en_Shift, cntDato => cnt_Dato, 
            DataADC => s_DATA_RAW, CS => CS_ADC);

    CS <= CS_ADC;
    DRDY <= s_DRDY;
    DATA_OUT <= s_DATA_RAW; 
    
    FIR_OUT <= (others => '0');
    MAV_OUT <= (others => '0');
    PERIOD_OUT <= (others => '0');
    MAV_READY <= '0';

end Behavioral;