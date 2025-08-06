onerror {quit -f}
vlib work
vlog -work work group4_2023510142_Nursena_ALU.vo
vlog -work work group4_2023510142_Nursena_ALU.vt
vsim -novopt -c -t 1ps -L cycloneiii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.group4_2023510142_Nursena_ALU_vlg_vec_tst
vcd file -direction group4_2023510142_Nursena_ALU.msim.vcd
vcd add -internal group4_2023510142_Nursena_ALU_vlg_vec_tst/*
vcd add -internal group4_2023510142_Nursena_ALU_vlg_vec_tst/i1/*
add wave /*
run -all
