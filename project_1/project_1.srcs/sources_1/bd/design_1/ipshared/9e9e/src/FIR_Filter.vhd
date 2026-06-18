library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity FIR_Filter is
    Port ( 
        clk        : in  STD_LOGIC;
        rst        : in  STD_LOGIC;
        new_sample : in  STD_LOGIC;
        data_in    : in  STD_LOGIC_VECTOR(11 downto 0);
        filter_type: in  STD_LOGIC; 
        data_out   : out STD_LOGIC_VECTOR(11 downto 0);
        valid_out  : out STD_LOGIC
    );
end FIR_Filter;

architecture Behavioral of FIR_Filter is

    
    type tap_array is array (0 to 64) of signed(17 downto 0); 
    signal taps : tap_array := (others => (others => '0'));
    
    type coeff_array is array (0 to 64) of signed(8 downto 0);
    
   -- =========================================================
    -- COEFICIENTES CORREGIDOS: FILTRO PASO BANDA 
    -- =========================================================
    constant COEFFS_FIR : coeff_array := (
        -- Muestras 0-19: Ala exterior izquierda (-2)
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        
        -- Muestras 20-29: Ala interior izquierda (-4)
        to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9),
        to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9),
        
        -- Muestras 30-34: Pico Central Resonante (+32)
        to_signed(32, 9), to_signed(32, 9), to_signed(32, 9), to_signed(32, 9), to_signed(32, 9),
        
        -- Muestras 35-44: Ala interior derecha (-4)
        to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9),
        to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9), to_signed(-4, 9),
        
        -- Muestras 45-64: Ala exterior derecha (-2)
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9),
        to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9), to_signed(-2, 9)
    );
    signal coeffs_sel  : coeff_array;

begin

    coeffs_sel <= COEFFS_FIR; 

    process(clk)
        variable acc : signed(39 downto 0); 
        variable result_temp : signed(39 downto 0);
    begin
        if rising_edge(clk) then
            if rst = '1' then
                taps <= (others => (others => '0'));
                valid_out <= '0';
                data_out <= (others => '0');
            else
                valid_out <= '0';

                if new_sample = '1' then
                    -- 1. SHIFT REGISTER (Pipeline)
                    for k in 64 downto 1 loop
                        taps(k) <= taps(k-1);
                    end loop;
                    
                    -- Centramos la entrada restando 2048 (Eliminamos DC Offset para procesar)
                    taps(0) <= signed("000000" & data_in) - 2048; 

                    -- 2. MAC (Multiply-Accumulate)
                    acc := (others => '0');
                    for i in 0 to 64 loop
                        acc := acc + (taps(i) * coeffs_sel(i));
                    end loop;
                    
                    -- 3. ESCALADO Y OFFSET DE SALIDA
                    if filter_type = '0' then
                        result_temp := shift_right(acc, 12); 
                    else
                        -- Sumamos el offset +2048 para subirlo de nuevo al rango del ADC
                        result_temp := shift_right(acc, 12) + 2048;
                    end if;

                    -- 4. SATURACIÓN (CLIPPING)
                    if result_temp > 4095 then
                        data_out <= std_logic_vector(to_unsigned(4095, 12));
                    elsif result_temp < 0 then
                        data_out <= std_logic_vector(to_unsigned(0, 12));
                    else
                        data_out <= std_logic_vector(resize(unsigned(result_temp), 12));
                    end if;
                    
                    valid_out <= '1';
                end if;
            end if;
        end if;
    end process;

end Behavioral;