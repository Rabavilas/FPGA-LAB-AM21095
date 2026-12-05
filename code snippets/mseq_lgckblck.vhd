library ieee;
use ieee.std_logic_1164.all;

entity mseq_lgckblck is
    port (
        in_bt   : in std_logic;
        in_mux  : in std_logic;
        s0      : out std_logic;
        s1      : out std_logic    
    );
end entity;

architecture rtl of mseq_lgckblck is 
    signal s0_int : std_logic;
    begin
        s1 <= in_bt;
        s0_int <= not in_mux;
        s0 <= s0_int;
end architecture rtl;
