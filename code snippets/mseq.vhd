library ieee;
use ieee.std_logic_1164.all;
use work.mseqlib.all;


entity mseq is
    port( 
        ir      : in std_logic_vector(3 downto 0);
        clock   : in std_logic ; 
        reset   : in std_logic ;
        z       : in std_logic ;
        code    : out std_logic_vector(35 downto 0);
        mOPs    : out std_logic_vector(26 downto 0)
    );
end mseq;

architecture arc of mseq is
    signal ir_map : std_logic_vector(5 downto 0);
    signal address_reg : std_logic_vector(5 downto 0);
    signal address_mux_out : std_logic_vector(5 downto 0);
    signal address_mux_sel : std_logic_vector(1 downto 0);
    signal address_load, address_inc : std_logic;
    signal branch_s0, branch_s1 : std_logic;
    signal condition_z, condition_not_z : std_logic;
    signal condition_mux_out : std_logic_vector(0 downto 0);
    signal microcode_word : std_logic_vector(35 downto 0);

    constant ZERO_ADDRESS : std_logic_vector(5 downto 0) := (others => '0');

begin
    condition_z <= z;
    condition_not_z <= not z;

    ir_map_inst : mseq_irmap
        port map (
            ir_sig  => ir,
            map_out => ir_map
        );

    condition_mux : mux4
        generic map (
            n => 1
        )
        port map (
            a   => "1",
            b   => (0 => condition_z),
            c   => (0 => condition_not_z),
            d   => "0",
            sel => microcode_word(35 downto 34),
            y   => condition_mux_out
        );

    branch_logic : mseq_lgckblck
        port map (
            in_bt  => microcode_word(33),
            in_mux => condition_mux_out(0),
            s0     => branch_s0,
            s1     => branch_s1
        );

    address_mux_sel <= branch_s1 & branch_s0;

    address_mux : mux4
        generic map (
            n => 6
        )
        port map (
            a   => address_reg,
            b   => microcode_word(5 downto 0),
            c   => ir_map,
            d   => ZERO_ADDRESS,
            sel => address_mux_sel,
            y   => address_mux_out
        );

    address_load <= '1' when address_mux_sel /= "00" else '0';
    address_inc <= '1' when address_mux_sel = "00" else '0';

    address_register : regnbit
        generic map (
            n => 6
        )
        port map (
            clk  => clock,
            rst  => reset,
            ld   => address_load,
            inc  => address_inc,
            din  => address_mux_out,
            dout => address_reg
        );

    microcode_memory : mseq_rom
        port map (
            address => address_reg,
            clock   => clock,
            q       => microcode_word
        );

    code <= microcode_word;
    mOPs <= microcode_word(32 downto 6);
end architecture arc;

