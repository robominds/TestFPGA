library ieee;
use ieee.std_logic_1164.all;

entity top_tb is
end entity;

architecture tb of top_tb is
    signal clk_i : std_logic := '0';
    signal btn_i : std_logic := '0';
    signal led_o : std_logic;

    constant CLK_PERIOD : time := 37 ns;
begin
    dut: entity work.top
        generic map (
            CLK_HZ   => 27000000,
            BLINK_HZ => 1000000
        )
        port map (
            clk_i => clk_i,
            btn_i => btn_i,
            led_o => led_o
        );

    clk_i <= not clk_i after CLK_PERIOD / 2;

    process
    begin
        wait for 1 us;
        btn_i <= '1';
        wait for 10 us;
        btn_i <= '0';
        wait for 2 us;
        assert false report "Simulation finished" severity failure;
    end process;
end architecture;
