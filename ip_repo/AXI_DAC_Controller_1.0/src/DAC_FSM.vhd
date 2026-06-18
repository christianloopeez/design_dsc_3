library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DAC_FSM is
    Port ( 
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC;
        start     : in  STD_LOGIC;

        enShift   : out STD_LOGIC;
        LoadData  : out STD_LOGIC;
        nSYNC     : out STD_LOGIC;
        DONE      : out STD_LOGIC;

        -- DEBUG
        shiftCounter_out : out STD_LOGIC_VECTOR(3 downto 0);
        state_out        : out STD_LOGIC_VECTOR(1 downto 0);
        tick_out         : out STD_LOGIC
    );
end DAC_FSM;

architecture Behavioral of DAC_FSM is

    -- MISMOS ESTADOS EXACTOS QUE TUS COMPAÑEROS
    type estados is (IDLE, LOAD_DATA, SiftOUT, SyncData);
    signal e_act : estados := IDLE;
    
    signal shiftCounter : unsigned(3 downto 0) := (others => '0');

begin

    -- LÓGICA DE ESTADOS
    process(clk, rst)
    begin
        if rst = '1' then
            e_act <= IDLE;
            shiftCounter <= (others => '0');
        elsif rising_edge(clk) then
            case e_act is
                when IDLE =>
                    shiftCounter <= (others => '0');
                    if start = '1' then
                        e_act <= LOAD_DATA;
                    end if;

                when LOAD_DATA =>
                    e_act <= SiftOUT;

                when SiftOUT =>
                    if shiftCounter = 15 then
                        e_act <= SyncData;
                    else
                        shiftCounter <= shiftCounter + 1;
                    end if;

                when SyncData =>
                    if start = '0' then
                        e_act <= IDLE;
                    end if;
            end case;
        end if;
    end process;

    -- DEFINICIÓN DE SALIDAS EXACTAS DE TUS COMPAÑEROS
    process(e_act)
    begin
        case e_act is
            when IDLE =>
                enShift  <= '0';
                DONE     <= '1';
                nSYNC    <= '1';
                LoadData <= '1';
                
            when LOAD_DATA =>
                enShift  <= '0';
                DONE     <= '0';
                nSYNC    <= '1';
                LoadData <= '1';
                
            when SiftOUT =>
                enShift  <= '1';
                DONE     <= '0';
                nSYNC    <= '0';
                LoadData <= '0';
                
            when SyncData =>
                enShift  <= '0';
                DONE     <= '0';
                nSYNC    <= '1';
                LoadData <= '0';
        end case;
    end process;

    -- DEBUG
    shiftCounter_out <= std_logic_vector(shiftCounter);
    tick_out <= '1' when (e_act = SiftOUT) else '0';
    
    process(e_act)
    begin
        case e_act is
            when IDLE      => state_out <= "00";
            when LOAD_DATA => state_out <= "01";
            when SiftOUT   => state_out <= "10";
            when SyncData  => state_out <= "11";
        end case;
    end process;

end Behavioral;