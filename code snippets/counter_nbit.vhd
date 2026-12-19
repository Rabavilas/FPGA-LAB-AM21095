library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_nbit is
    generic (
        N : positive := 3
    );
    port (
        clk   : in  std_logic;
        inc   : in  std_logic;
        rst   : in  std_logic;
        count : out std_logic_vector(N - 1 downto 0)
    );
end entity counter_nbit;

architecture rtl of counter_nbit is
    signal count_reg : unsigned(N - 1 downto 0);
begin
    count <= std_logic_vector(count_reg);

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count_reg <= (others => '0');
            elsif inc = '1' then
                count_reg <= count_reg + 1;
            end if;
        end if;
    end process;
end architecture rtl;