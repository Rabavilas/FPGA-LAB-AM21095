library ieee;
use ieee.std_logic_1164.all;

entity control_logic is
    port (
        instr : in  std_logic_vector(15 downto 0);
        t     : in  std_logic_vector(7 downto 0);
        inc   : out std_logic;
        clr   : out std_logic;
        mOPs  : out std_logic_vector(26 downto 0)
    );
end entity control_logic;

architecture rtl of control_logic is

    signal INOP, ILDAC, ISTAC, IMVAC, IMOVR, IJUMP, IJMPZ, IJPNZ : std_logic;
    signal IADD, ISUB, IINAC, ICLAC, IAND, IOR, IXOR, INOT       : std_logic;

    signal FETCH1, FETCH2, FETCH3 : std_logic;
    signal NOP1                   : std_logic;
    signal LDAC1, LDAC2, LDAC3, LDAC4, LDAC5 : std_logic;
    signal STAC1, STAC2, STAC3, STAC4, STAC5 : std_logic;
    signal MVAC1, MOVR1           : std_logic;
    signal JUMP1, JUMP2, JUMP3    : std_logic;
    signal JMPZ1, JMPZ2, JMPZ3    : std_logic;
    signal JPNZ1, JPNZ2, JPNZ3    : std_logic;
    signal ADD1, SUB1, INAC1, CLAC1 : std_logic;
    signal AND1, OR1, XOR1, NOT1    : std_logic;

    signal clr_int : std_logic;

begin

    INOP  <= instr(0);
    ILDAC <= instr(1);
    ISTAC <= instr(2);
    IMVAC <= instr(3);
    IMOVR <= instr(4);
    IJUMP <= instr(5);
    IJMPZ <= instr(6);
    IJPNZ <= instr(7);
    IADD  <= instr(8);
    ISUB  <= instr(9);
    IINAC <= instr(10);
    ICLAC <= instr(11);
    IAND  <= instr(12);
    IOR   <= instr(13);
    IXOR  <= instr(14);
    INOT  <= instr(15);

    FETCH1 <= t(0);
    FETCH2 <= t(1);
    FETCH3 <= t(2);

    NOP1   <= INOP and t(3);

    LDAC1  <= ILDAC and t(3);
    LDAC2  <= ILDAC and t(4);
    LDAC3  <= ILDAC and t(5);
    LDAC4  <= ILDAC and t(6);
    LDAC5  <= ILDAC and t(7);

    STAC1  <= ISTAC and t(3);
    STAC2  <= ISTAC and t(4);
    STAC3  <= ISTAC and t(5);
    STAC4  <= ISTAC and t(6);
    STAC5  <= ISTAC and t(7);

    MVAC1  <= IMVAC and t(3);
    MOVR1  <= IMOVR and t(3);

    JUMP1  <= IJUMP and t(3);
    JUMP2  <= IJUMP and t(4);
    JUMP3  <= IJUMP and t(5);

    JMPZ1  <= IJMPZ and t(3);
    JMPZ2  <= IJMPZ and t(4);
    JMPZ3  <= IJMPZ and t(5);

    JPNZ1  <= IJPNZ and t(3);
    JPNZ2  <= IJPNZ and t(4);
    JPNZ3  <= IJPNZ and t(5);

    ADD1   <= IADD and t(3);
    SUB1   <= ISUB and t(3);
    INAC1  <= IINAC and t(3);
    CLAC1  <= ICLAC and t(3);
    AND1   <= IAND and t(3);
    OR1    <= IOR and t(3);
    XOR1   <= IXOR and t(3);
    NOT1   <= INOT and t(3);

    clr_int <= NOP1 or LDAC5 or STAC5 or MVAC1 or MOVR1 or
               JUMP3 or JMPZ3 or JPNZ3 or
               ADD1 or SUB1 or INAC1 or CLAC1 or
               AND1 or OR1 or XOR1 or NOT1;

    clr <= clr_int;
    inc <= not clr_int;

    mOPs(26) <= FETCH1 or FETCH3 or LDAC3 or STAC3;                                         -- ARLOAD
    mOPs(25) <= LDAC1 or STAC1 or JUMP1 or JMPZ1 or JPNZ1;                                  -- ARINC
    mOPs(24) <= JUMP3 or JMPZ3 or JPNZ3;                                                    -- PCLOAD
    mOPs(23) <= FETCH2 or LDAC1 or LDAC2 or STAC1 or STAC2 or JMPZ1 or JMPZ2 or JPNZ1 or JPNZ2; -- PCINC
    mOPs(22) <= FETCH2 or LDAC1 or LDAC2 or LDAC4 or STAC1 or STAC2 or STAC4 or
                JUMP1 or JUMP2 or JMPZ1 or JMPZ2 or JPNZ1 or JPNZ2;                         -- DRLOAD
    mOPs(21) <= LDAC2 or STAC2 or JUMP2 or JMPZ2 or JPNZ2;                                  -- TRLOAD
    mOPs(20) <= FETCH3;                                                                     -- IRLOAD
    mOPs(19) <= MVAC1;                                                                      -- RLOAD
    mOPs(18) <= LDAC5 or MOVR1 or ADD1 or SUB1 or INAC1 or CLAC1 or
                AND1 or OR1 or XOR1 or NOT1;                                                -- ACLOAD
    mOPs(17) <= LDAC5 or MOVR1 or ADD1 or SUB1 or INAC1 or CLAC1 or
                AND1 or OR1 or XOR1 or NOT1;                                                -- ZLOAD
    mOPs(16) <= FETCH2 or LDAC1 or LDAC2 or LDAC4 or STAC1 or STAC2 or
                JUMP1 or JUMP2 or JMPZ1 or JMPZ2 or JPNZ1 or JPNZ2;                         -- READ
    mOPs(15) <= STAC5;                                                                      -- WRITE
    mOPs(14) <= FETCH2 or LDAC1 or LDAC2 or LDAC4 or STAC1 or STAC2 or
                JUMP1 or JUMP2 or JMPZ1 or JMPZ2 or JPNZ1 or JPNZ2;                         -- MEMBUS
    mOPs(13) <= STAC5;                                                                      -- BUSMEM
    mOPs(12) <= FETCH1 or FETCH3;                                                           -- PCBUS
    mOPs(11) <= LDAC2 or LDAC3 or LDAC5 or STAC2 or STAC3 or STAC5 or
                JUMP2 or JUMP3 or JMPZ2 or JMPZ3 or JPNZ2 or JPNZ3;                         -- DRBUS
    mOPs(10) <= LDAC3 or STAC3 or JUMP3 or JMPZ3 or JPNZ3;                                  -- TRBUS
    mOPs(9)  <= MOVR1 or ADD1 or SUB1 or AND1 or OR1 or XOR1;                               -- RBUS
    mOPs(8)  <= STAC4 or MVAC1;                                                             -- ACBUS
    mOPs(7)  <= AND1;                                                                       -- ANDOP
    mOPs(6)  <= OR1;                                                                        -- OROP
    mOPs(5)  <= XOR1;                                                                       -- XOROP
    mOPs(4)  <= NOT1;                                                                       -- NOTOP
    mOPs(3)  <= INAC1;                                                                      -- ACINC
    mOPs(2)  <= CLAC1;                                                                      -- ACZERO
    mOPs(1)  <= ADD1;                                                                       -- PLUS
    mOPs(0)  <= SUB1;                                                                       -- MINUS

end architecture rtl;