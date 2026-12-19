library ieee;
use ieee.std_logic_1164.all;

package hardwiredlib is
    component decoder_3to8 is
        port (
            din  : in  std_logic_vector(2 downto 0);
            dout : out std_logic_vector(7 downto 0)
        );
    end component decoder_3to8;

    component decoder_4to16 is
        port (
            din  : in  std_logic_vector(3 downto 0);
            dout : out std_logic_vector(15 downto 0)
        );
    end component decoder_4to16;

    component counter_nbit is
        generic (
            N : positive := 3
        );
        port (
            clk   : in  std_logic;
            inc   : in  std_logic;
            rst   : in  std_logic;
            count : out std_logic_vector(N - 1 downto 0)
        );
    end component counter_nbit;

    component control_logic is
        port (
            instr : in  std_logic_vector(15 downto 0);
            t     : in  std_logic_vector(7 downto 0);
            z     : in  std_logic;
            inc   : out std_logic;
            clr   : out std_logic;
            mOPs  : out std_logic_vector(26 downto 0)
        );
    end component control_logic;
end package hardwiredlib;
