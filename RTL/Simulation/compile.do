# Create work library
vlib work

# Compile SRAM design
vlog -sv ../sram.sv

# Compile interface
vlog -sv +incdir+../Testbench ../Testbench/interface.sv

# Compile complete testbench
vlog -sv +incdir+../Testbench ../Testbench/sram_top.sv
