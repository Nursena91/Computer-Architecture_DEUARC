library verilog;
use verilog.vl_types.all;
entity group4_2023510142_Nursena_ALU_vlg_sample_tst is
    port(
        RS              : in     vl_logic_vector(3 downto 0);
        S2              : in     vl_logic_vector(3 downto 0);
        SEL             : in     vl_logic_vector(2 downto 0);
        sampler_tx      : out    vl_logic
    );
end group4_2023510142_Nursena_ALU_vlg_sample_tst;
