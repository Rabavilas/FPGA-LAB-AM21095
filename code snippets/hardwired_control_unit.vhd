library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all; 
use work.hardwiredlib.all; 
 
entity hardwired is 
    port(
        ir              : in std_logic_vector(3 downto 0); 
        clock, reset    : in std_logic ; 
        z               : in std_logic ; 
        mOPs            : out std_logic_vector(26 downto 0); 
        tstate          : out std_logic_vector(2 downto 0)); 
end hardwired; 


architecture arc of hardwired is
    signal inst_out_int : std_logic_vector(15 downto 0);
    signal count_out_int : std_logic_vector(2 downto 0);
    signal state_out_int : std_logic_vector(7 downto 0);
    signal inc_int       : std_logic;
    signal clr_int       : std_logic;
    signal cnt_rst_int   : std_logic;
begin
    instruction_decoder : decoder_4to16
        port map (
            din  => ir,             --input from top level
            dout => inst_out_int    --internal signal output to logic block
        );

    instruction_counter : counter_nbit
        generic map (
            N => 3
        )
        port map (
            clk   => clock,         --input from top level
            inc   => inc_int,       --internal signal input from logic block
            rst   => cnt_rst_int,   --internal signal input from logic block plus something else 
            count => count_out_int  --internal signal output to state decoder
        );

    state_decoder : decoder_3to8
        port map (
            din  => count_out_int,  --internal signal input from counter
            dout => state_out_int   --internal signal output to logic block
        );

    control_logic_block : control_logic
        port map (
            instr => inst_out_int,  --internal signal input from instruction decoder
            t     => state_out_int, --internal signal input from state decoder
            z     => z,             --input from top level
            inc   => inc_int,       --internal signal output to some logic then to counter
            clr   => clr_int,       --internal signal output to some logic then to counter (OR operation between last states)
            mOPs  => mOPs           --output to top level
        );

    cnt_rst_int <= (not reset) or clr_int;
    tstate <= count_out_int;        --dont know about this, ask ai to clarify if confusion with t in logic block
end arc;