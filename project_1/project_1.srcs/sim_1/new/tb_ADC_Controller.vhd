library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ADC_Controller is
end tb_ADC_Controller;

architecture Behavioral of tb_ADC_Controller is

    -- Señales DUT
    signal start    : std_logic := '0';
    signal clk100   : std_logic := '0';
    signal D1       : std_logic := '0';
    signal rst      : std_logic := '1';

    signal CS       : std_logic;
    signal sclk     : std_logic;
    signal DATA_OUT : std_logic_vector(11 downto 0);
    signal DRDY     : std_logic;

    constant clk_period : time := 10 ns;

    -- Frame ADC: 4 dummy + 12 bits
    signal adc_frame : std_logic_vector(15 downto 0) :=
                       "0000" & "101010110011";

    signal bit_index : integer := 15;

begin

    ----------------------------------------------------------------
    -- DUT
    ----------------------------------------------------------------
    DUT: entity work.ADC_Controller
        port map (
            start    => start,
            clk100   => clk100,
            D1       => D1,
            rst      => rst,
            CS       => CS,
            sclk     => sclk,
            DATA_OUT => DATA_OUT,
            DRDY     => DRDY
        );

    ----------------------------------------------------------------
    -- Clock 100 MHz
    ----------------------------------------------------------------
    clk_process : process
    begin
        while true loop
            clk100 <= '0';
            wait for clk_period/2;
            clk100 <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    ----------------------------------------------------------------
    -- Estímulos
    ----------------------------------------------------------------
    stim_proc: process
    begin
        -- Reset
        rst <= '1';
        wait for 100 ns;
        rst <= '0';

        wait for 50 ns;

        -- Primera adquisición
        start <= '1';
        wait for 20 ns;
        start <= '0';

        wait until DRDY = '1';

        wait for 200 ns;

        -- Segunda adquisición
        start <= '1';
        wait for 20 ns;
        start <= '0';

        wait;
    end process;

    ----------------------------------------------------------------
    -- Modelo ADC (MISO)
    ----------------------------------------------------------------
    adc_model : process(sclk, CS)
    begin
        if CS = '1' then
            bit_index <= 15;
            D1 <= '0';

        elsif rising_edge(sclk) then
            if bit_index >= 0 then
                D1 <= adc_frame(bit_index);
                bit_index <= bit_index - 1;
            else
                D1 <= '0';
            end if;
        end if;
    end process;

    ----------------------------------------------------------------
    -- Checker automático
    ----------------------------------------------------------------
    checker : process
    begin
        wait until DRDY = '1';
        wait for 10 ns;

        assert DATA_OUT = "101010110011"
        report "ERROR: DATA_OUT incorrecto"
        severity error;

        wait;
    end process;

end Behavioral;