onerror {quit -f}
vlib work
vlog -work work Ayse-Zeynep-Uras_2023510192_Group4_Lab5_Project_BUS.vo
vlog -work work Ayse-Zeynep-Uras_2023510192_Group4_Lab5_Project_BUS.vt
vsim -novopt -c -t 1ps -L cycloneiii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.Ayse-Zeynep-Uras_2023510192_Group4_Lab5_Project_BUS_vlg_vec_tst
vcd file -direction Ayse-Zeynep-Uras_2023510192_Group4_Lab5_Project_BUS.msim.vcd
vcd add -internal Ayse-Zeynep-Uras_2023510192_Group4_Lab5_Project_BUS_vlg_vec_tst/*
vcd add -internal Ayse-Zeynep-Uras_2023510192_Group4_Lab5_Project_BUS_vlg_vec_tst/i1/*
add wave /*
run -all
