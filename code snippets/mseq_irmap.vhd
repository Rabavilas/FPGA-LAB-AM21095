library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mseq_irmap is
    port (
        ir_sig  : in std_logic_vector(3 downto 0);
        map_out : out std_logic_vector(5 downto 0)
    );
end entity mseq_irmap;

architecture arch of mseq_irmap is
    begin 
        map_out <= ir_sig & "00";
end architecture arch; 
        