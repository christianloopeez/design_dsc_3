----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.04.2026 16:16:26
-- Design Name: 
-- Module Name: DAC_FSM - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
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

    type state_type is (IDLE, SiftOUT, SyncData);
    signal state : state_type := IDLE;

    signal shiftCounter : unsigned(3 downto 0) := (others => '0');

begin

    ----------------------------------------------------------------
    -- LÓGICA DE ESTADO
    ----------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            state <= IDLE;
            shiftCounter <= (others => '0');

        elsif rising_edge(clk) then

            case state is

                when IDLE =>
                    shiftCounter <= (others => '0');

                    if start = '1' then
                        state <= SiftOUT;
                    end if;

                when SiftOUT =>
                    if shiftCounter = "1111" then
                        state <= SyncData;
                    else
                        shiftCounter <= shiftCounter + 1;
                    end if;

                when SyncData =>
                    if start = '0' then
                        state <= IDLE;
                    end if;

            end case;
        end if;
    end process;

    ----------------------------------------------------------------
    -- SALIDAS
    ----------------------------------------------------------------
    process(state)
    begin
        case state is

            when IDLE =>
                enShift  <= '0';
                DONE     <= '1';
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

    ----------------------------------------------------------------
    -- DEBUG
    ----------------------------------------------------------------
    shiftCounter_out <= std_logic_vector(shiftCounter);

    -- Codificación de estados:
    -- IDLE = 00
    -- SiftOUT = 01
    -- SyncData = 10
    process(state)
    begin
        case state is
            when IDLE     => state_out <= "00";
            when SiftOUT  => state_out <= "01";
            when SyncData => state_out <= "10";
        end case;
    end process;

    -- Tick de conteo (solo cuando incrementa)
    tick_out <= '1' when (state = SiftOUT) else '0';

end Behavioral;