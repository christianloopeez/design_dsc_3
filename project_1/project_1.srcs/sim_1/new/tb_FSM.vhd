library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_FSM is
end tb_FSM;

architecture Behavioral of tb_FSM is

    signal start       : std_logic := '0';
    signal clk         : std_logic := '0';
    signal rst         : std_logic := '1';
    signal sample_tick : std_logic := '0';
    signal cntDato     : std_logic_vector(4 downto 0) := (others => '0');

    signal CS       : std_logic;
    signal en_Shift : std_logic;
    signal DRDY     : std_logic;
    signal rst_cnt  : std_logic;

    -- DEBUG STATES
    signal st_hold     : std_logic;
    signal st_fporch   : std_logic;
    signal st_shifting : std_logic;
    signal st_bporch   : std_logic;

    constant clk_period : time := 10 ns;

begin

    DUT: entity work.FSM
        port map (
            start       => start,
            cntDato     => cntDato,
            clk         => clk,
            rst         => rst,
            sample_tick => sample_tick,
            CS          => CS,
            en_Shift    => en_Shift,
            DRDY        => DRDY,
            rst_cnt     => rst_cnt,
            st_hold     => st_hold,
            st_fporch   => st_fporch,
            st_shifting => st_shifting,
            st_bporch   => st_bporch
        );

    ----------------------------------------------------------------
    -- Clock
    ----------------------------------------------------------------
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    ----------------------------------------------------------------
    -- sample_tick
    ----------------------------------------------------------------
    tick_process : process
    begin
        while true loop
            sample_tick <= '0';
            wait for 40 ns;
            sample_tick <= '1';
            wait for 10 ns;
        end loop;
    end process;

    ----------------------------------------------------------------
    -- contador simulado
    ----------------------------------------------------------------
    counter_process : process(clk)
    begin
        if rising_edge(clk) then
            if rst_cnt = '1' then
                cntDato <= (others => '0');
            elsif en_Shift = '1' then
                cntDato <= std_logic_vector(unsigned(cntDato) + 1);
            end if;
        end if;
    end process;

    ----------------------------------------------------------------
    -- estímulos
    ----------------------------------------------------------------
    stim_proc : process
    begin
        rst <= '1';
        wait for 100 ns;
        rst <= '0';

        wait for 50 ns;

        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until DRDY = '1';

        wait for 200 ns;

        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait;
    end process;

end Behavioral;