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

    -- Señales para el Prescaler (100MHz a 25MHz)
    signal clkDiv : std_logic := '0';
    signal count  : integer range 0 to 1 := 0; 

    -- Atrapa-pulsos para adaptar los 100MHz
    signal start_latched : std_logic := '0';
    signal ctrl_DONE     : std_logic;

    -- Señales de control interno
    signal ctrl_enShift  : std_logic;
    signal ctrl_LoadData : std_logic;
    signal ctrl_nSYNC    : std_logic;

begin

    -- PRESCALER EXACTO DE TUS COMPAÑEROS (Adaptado a tus 100MHz)
    process(clk100, rst)
    begin
        if rst = '1' then
            count <= 0;
            clkDiv <= '0';
        elsif rising_edge(clk100) then
            if count = 1 then
                count <= 0;
                clkDiv <= not clkDiv;
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    -- ATRAPA-PULSOS (Evita que la orden de START se pierda por la velocidad)
    process(clk100, rst)
    begin
        if rst = '1' then
            start_latched <= '0';
        elsif rising_edge(clk100) then
            if start = '1' then
                start_latched <= '1';
            elsif ctrl_DONE = '0' then 
                start_latched <= '0';
            end if;
        end if;
    end process;

    -- INSTANCIA DE LA MÁQUINA DE ESTADOS
    FSM_inst : entity work.DAC_FSM
        port map (
            clk       => clkDiv,
            rst       => rst,
            start     => start_latched, 
            enShift   => ctrl_enShift,
            LoadData  => ctrl_LoadData,
            nSYNC     => ctrl_nSYNC,
            DONE      => ctrl_DONE,
            shiftCounter_out => shiftCounter_out,
            state_out        => state_out,
            tick_out         => tick_out
        );

    -- INSTANCIA DEL REGISTRO DE DESPLAZAMIENTO
    SR_inst : entity work.DAC_ShiftRegister
        port map (
            clk      => clkDiv,
            rst      => rst,
            enShift  => ctrl_enShift,
            LoadData => ctrl_LoadData,
            data_in  => data_in,
            DIN      => DIN
        );

    -- SALIDAS FÍSICAS
    CS   <= ctrl_nSYNC;
    SCLK <= clkDiv;
    DONE <= ctrl_DONE;

end Behavioral;