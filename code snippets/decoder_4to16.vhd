library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder_4to16 is
    port (
        din  : in  std_logic_vector(3 downto 0);
        dout : out std_logic_vector(15 downto 0)
    );
end entity decoder_4to16;

architecture rtl of decoder_4to16 is
begin
    dout <= std_logic_vector(shift_left(to_unsigned(1, dout'length), to_integer(unsigned(din))));
end architecture rtl;