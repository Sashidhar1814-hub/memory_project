vlib work
vsim list.svh
vopt tb +cover=fcbest -o 5wr_5rd
vsim -coverage 5wr_5rd +test_name=5wr_5rd +N=5
coverage save -onexit 5wr_5rd.ucdb
do exclusion.do
add wave -r sim:/tb/pif/*
run -all
