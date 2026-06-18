library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DAC_Controller is
    Port (
        clk100  : in STD_LOGIC;
        rst     : in STD_LOGIC;
        start   : in STD_LOGIC;
        data_in : in STD_LOGIC_VECTOR(11 downto 0);

        CS      : out STD_LOGIC;
        SCLK    : out STD_LOGIC;
        DIN     : out STD_LOGIC;
        DONE    : out STD_LOGIC;

        -- DEBUG
        shiftCounter_out : out STD_LOGIC_VECTOR(3 downto 0);
        state_out        : out STD_LOGIC_VECTOR(1 downto 0);
        tick_out         : out STD_LOGIC
    );
end DAC_Controller;

architecture Behavioral of DAC_Controller is

    signal enShift   : std_logic;
    signal LoadData  : std_logic;
    signal nSYNC     : std_logic;
    signal DONE_int  : std_logic;

    -- Señales para el Prescaler (100MHz -> 10MHz)
    signal count   : integer range 0 to 4 := 0;
    signal clk_dac : std_logic := '0';
    
    -- Atrapa-pulsos para la señal START
    signal start_latched : std_logic := '0';

begin

    -- 1. PRESCALER: Generamos un reloj lento de 10 MHz para el DAC
    process(clk100, rst)
    begin
        if rst = '1' then
            count <= 0;
            clk_dac <= '0';
        elsif rising_edge(clk100) then
            -- Cambia de estado cada 5 ciclos de 100MHz (50ns High / 50ns Low = 100ns Periodo = 10 MHz)
            if count = 4 then
                count <= 0;
                clk_dac <= not clk_dac; 
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    -- 2. ATRAPA-PULSOS: Asegura que la FSM lenta vea el 'start' del procesador rápido
    process(clk100, rst)
    begin
        if rst = '1' then
            start_latched <= '0';
        elsif rising_edge(clk100) then
            if start = '1' then
                start_latched <= '1';
            elsif DONE_int = '0' then 
                start_latched <= '0'; -- Lo borramos en cuanto la FSM arranca
            end if;
        end if;
    end process;

    -- 3. FSM (CONTROL TOTAL) - Ahora corre a 10 MHz
    FSM_inst : entity work.dac_fsm
        port map (
            clk       => clk_dac,
            rst       => rst,
            start     => start_latched,
            enShift   => enShift,
            LoadData  => LoadData,
            nSYNC     => nSYNC,
            DONE      => DONE_int,
            shiftCounter_out => shiftCounter_out,
            state_out        => state_out,
            tick_out         => tick_out
        );

    -- 4. SHIFT REGISTER - Ahora corre a 10 MHz
    SR_inst : entity work.DAC_ShiftRegister
        port map (
            clk      => clk_dac,
            rst      => rst,
            enShift  => enShift,
            LoadData => LoadData,
            data_in  => data_in,
            DIN      => DIN
        );

    ----------------------------------------------------------------
    -- SALIDAS
    ----------------------------------------------------------------
    DONE <= DONE_int;
    CS   <= nSYNC;
    
    -- El reloj que va al chip físico es idéntico a clk_dac. 
    -- Como la FSM y el ShiftReg cambian los datos en el flanco de subida, 
    -- el chip DAC leerá el dato de forma estable en el flanco de bajada.
    SCLK <= clk_dac;

end Behavioral;