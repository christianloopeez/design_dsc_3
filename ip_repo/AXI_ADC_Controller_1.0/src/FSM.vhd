library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM is
    Port ( start : in STD_LOGIC;
           cnt : in STD_LOGIC_VECTOR (4 downto 0); 
           cntDato : in STD_LOGIC_VECTOR (4 downto 0);
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           sample_tick : in STD_LOGIC;
           CS : out STD_LOGIC;
           en_cnt : out STD_LOGIC;
           en_Shift : out STD_LOGIC;
           DRDY : out STD_LOGIC;
           rst_cnt : out STD_LOGIC);
end FSM;

architecture Behavioral of FSM is
    type estados is (HOLD, FPORCH, SyncData, BPORCH);
    signal e_act, e_sig : estados;
begin
    P_SEQ_FSM: Process (rst, clk)
    begin
        if rst = '1' then
            e_act <= HOLD;
        elsif rising_edge(clk) then
            e_act <= e_sig;
        end if;
    end process;

    P_COMB_FSM: Process (e_act, start, cnt, cntDato, sample_tick)
    begin
        CS <= '1'; DRDY <= '0'; en_cnt <= '0'; en_Shift <= '0'; rst_cnt <= '0';
        e_sig <= e_act;

        case e_act is
            when HOLD =>
                CS <= '1'; rst_cnt <= '1';
                if start = '1' then e_sig <= FPORCH; end if;

            when FPORCH =>
                CS <= '0'; en_cnt <= '1'; rst_cnt <= '0';
                if cnt >= "00101" then e_sig <= SyncData; end if;

            when SyncData =>
                CS <= '0'; rst_cnt <= '1';
                if sample_tick = '1' then en_Shift <= '1'; else en_Shift <= '0'; end if;
                if cntDato = "10000" then e_sig <= BPORCH; end if;

            when BPORCH =>
                CS <= '1'; DRDY <= '1'; en_cnt <= '1'; rst_cnt <= '0';
                if cnt >= "01100" then e_sig <= HOLD; end if;
        end case;
    end process;
end Behavioral;