library verilog;
use verilog.vl_types.all;
entity group4_2023510142_Nursena_ALU is
    port(
        Overflow        : out    vl_logic;
        RS              : in     vl_logic_vector(3 downto 0);
        SEL             : in     vl_logic_vector(2 downto 0);
        S2              : in     vl_logic_vector(3 downto 0);
        RD              : out    vl_logic_vector(3 downto 0)
    );
end group4_2023510142_Nursena_ALU;
