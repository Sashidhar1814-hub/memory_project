vlib work
vlog list.svh
vsim tb +test_name=Nwr_Nrd +N=16 
add wave -r sim:/tb/pif/*
run -all
