library ieee;
use ieee.std_logic_1164.all;

-- seg(0) = a ... seg(6) = g, τα τμήματα ανάβουν με '0'
entity hex7seg is
    port (
        hex : in  std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0)
    );
end hex7seg;

architecture arc of hex7seg is
begin
    with hex select
        seg <= "1000000" when "0000", -- 0: abcdef
               "1111001" when "0001", -- 1: bc
               "0100100" when "0010", -- 2: abdeg
               "0110000" when "0011", -- 3: abcdg
               "0011001" when "0100", -- 4: bcfg
               "0010010" when "0101", -- 5: acdfg
               "0000010" when "0110", -- 6: acdefg
               "1111000" when "0111", -- 7: abc
               "0000000" when "1000", -- 8: abcdefg
               "0010000" when "1001", -- 9: abcdfg
               "0001000" when "1010", -- A: abcefg
               "0000011" when "1011", -- b: cdefg
               "1000110" when "1100", -- C: adef
               "0100001" when "1101", -- d: bcdeg
               "0000110" when "1110", -- E: adefg
               "0001110" when "1111", -- F: aefg
               "1111111" when others; -- όλα σβηστά
end arc;