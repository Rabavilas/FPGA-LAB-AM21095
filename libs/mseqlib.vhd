library ieee;
use ieee.std_logic_1164.all;

package mseqlib is

    component mux4 is
        generic (
            n : positive := 8
        );
        port (
            a   : in  std_logic_vector(n - 1 downto 0);
            b   : in  std_logic_vector(n - 1 downto 0);
            c   : in  std_logic_vector(n - 1 downto 0);
            d   : in  std_logic_vector(n - 1 downto 0);
            sel : in  std_logic_vector(1 downto 0);
            y   : out std_logic_vector(n - 1 downto 0)
        );
    end component mux4;

    component regnbit is
        generic (
            n : positive := 8
        );
        port (
            clk  : in  std_logic;
            rst  : in  std_logic;
            ld   : in  std_logic;
            inc  : in  std_logic;
            din  : in  std_logic_vector(n - 1 downto 0);
            dout : out std_logic_vector(n - 1 downto 0)
        );
    end component regnbit;

    component mseq_irmap is
        port (
            ir_sig  : in std_logic_vector(3 downto 0);
            map_out : out std_logic_vector(5 downto 0)
        );
    end component mseq_irmap;

    component mseq_lgckblck is
        port (
            in_bt  : in  std_logic;
            in_mux : in  std_logic;
            s0     : out std_logic;
            s1     : out std_logic
        );
    end component mseq_lgckblck;

    component mseq_rom is
        port (
            address : in  std_logic_vector(5 downto 0);
            clock   : in  std_logic := '1';
            q       : out std_logic_vector(35 downto 0)
        );
    end component mseq_rom;

end package mseqlib;