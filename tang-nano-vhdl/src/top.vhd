library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top is
    generic (
        CLK_HZ       : positive := 27000000;
        BLINK_HZ     : positive := 2
    );
    port (
        clk_i        : in  std_logic;
        btn_i        : in  std_logic;
        led_o        : out std_logic
    );
end entity;

architecture rtl of top is
    constant HALF_PERIOD_CYCLES : positive := CLK_HZ / (BLINK_HZ * 2);
    signal div_count            : unsigned(31 downto 0) := (others => '0');
    signal led_reg              : std_logic := '0';
    signal btn_ff1              : std_logic := '0';
    signal btn_ff2              : std_logic := '0';
begin
    process(clk_i)
    begin
        if rising_edge(clk_i) then
            btn_ff1 <= btn_i;
            btn_ff2 <= btn_ff1;

            if btn_ff2 = '1' then
                if to_integer(div_count) = HALF_PERIOD_CYCLES - 1 then
                    div_count <= (others => '0');
                    led_reg <= not led_reg;
                else
                    div_count <= div_count + 1;
                end if;
            else
                div_count <= (others => '0');
                led_reg <= '0';
            end if;
        end if;
    end process;

    led_o <= led_reg;
end architecture;
