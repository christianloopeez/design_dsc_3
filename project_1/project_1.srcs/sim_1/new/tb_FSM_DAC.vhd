library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_FSM_DAC is
end tb_FSM_DAC;

architecture Behavioral of tb_FSM_DAC is

    signal clk   : std_logic := '0';
    signal rst   : std_logic := '1';
    signal start : std_logic := '0';

    signal enShift  : std_logic;
    signal LoadData : std_logic;
    signal nSYNC    : std_logic;
    signal DONE     : std_logic;

    -- DEBUG
    signal shiftCounter_out : std_logic_vector(3 downto 0);
    signal state_out        : std_logic_vector(1 downto 0);
    signal tick_out         : std_logic;

    constant clk_period : time := 10 ns;

begin

    ----------------------------------------------------------------
    -- DUT
    ----------------------------------------------------------------
    DUT : entity work.DAC_FSM
        port map (
            clk       => clk,
            rst       => rst,
            start     => start,
            enShift   => enShift,
            LoadData  => LoadData,
            nSYNC     => nSYNC,
            DONE      => DONE,
            shiftCounter_out => shiftCounter_out,
            state_out        => state_out,
            tick_out         => tick_out
        );

    ----------------------------------------------------------------
    -- CLOCK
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
    -- ESTÍMULOS
    ----------------------------------------------------------------
    stim_proc : process
    begin

        -- RESET
        rst <= '1';
        wait for 30 ns;
        rst <= '0';

        -- ARRANQUE
        wait for 20 ns;

        start <= '1';
        wait for clk_period;
        start <= '0';

        -- DEJAR CORRER
        wait for 500 ns;

        -- SEGUNDO CICLO
        start <= '1';
        wait for clk_period;
        start <= '0';

        wait for 500 ns;

        wait;
    end process;

end Behavioral;