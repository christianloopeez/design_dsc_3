library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity FSM is
    Port ( 
        start       : in STD_LOGIC;
        cntDato     : in STD_LOGIC_VECTOR (4 downto 0);
        clk         : in STD_LOGIC;
        rst         : in STD_LOGIC;
        sample_tick : in STD_LOGIC;
        
        CS          : out STD_LOGIC;
        en_Shift    : out STD_LOGIC;
        DRDY        : out STD_LOGIC;
        rst_cnt     : out STD_LOGIC;

        -- DEBUG PARA WAVEFORM
        st_hold     : out std_logic;
        st_fporch   : out std_logic;
        st_shifting : out std_logic;
        st_bporch   : out std_logic
    );
end FSM;

architecture Behavioral of FSM is

    type state_type is (HOLD, FPORCH, SHIFTING, BPORCH);
    signal state : state_type := HOLD;

    signal wait_cnt : integer range 0 to 3 := 0;
    signal start_d : std_logic := '0';

begin

    ----------------------------------------------------------------
    -- DEBUG ONE-HOT (CLAVE PARA SCOPE)
    ----------------------------------------------------------------
    st_hold     <= '1' when state = HOLD else '0';
    st_fporch   <= '1' when state = FPORCH else '0';
    st_shifting <= '1' when state = SHIFTING else '0';
    st_bporch   <= '1' when state = BPORCH else '0';

    ----------------------------------------------------------------
    -- FSM
    ----------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            state <= HOLD;
            CS <= '1';
            en_Shift <= '0';
            DRDY <= '0';
            rst_cnt <= '1';
            wait_cnt <= 0;
            start_d <= '0';

        elsif rising_edge(clk) then

            start_d <= start;

            -- valores por defecto
            en_Shift <= '0';
            DRDY <= '0';
            rst_cnt <= '0';

            case state is

                when HOLD =>
                    CS <= '1';
                    rst_cnt <= '1';
                    wait_cnt <= 0;

                    if (start = '1' and start_d = '0') then
                        state <= FPORCH;
                    end if;

                when FPORCH =>
                    CS <= '0';

                    if wait_cnt = 2 then
                        state <= SHIFTING;
                        wait_cnt <= 0;
                    else
                        wait_cnt <= wait_cnt + 1;
                    end if;

                when SHIFTING =>
                    CS <= '0';

                    if sample_tick = '1' then
                        en_Shift <= '1';

                        if unsigned(cntDato) = 15 then
                            state <= BPORCH;
                            wait_cnt <= 0;
                        end if;
                    end if;

                when BPORCH =>
                    CS <= '0';
                    DRDY <= '1';

                    if wait_cnt = 1 then
                        state <= HOLD;
                        wait_cnt <= 0;
                    else
                        wait_cnt <= wait_cnt + 1;
                    end if;

            end case;
        end if;
    end process;

end Behavioral;