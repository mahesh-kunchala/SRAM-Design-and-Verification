# Load SRAM testbench
vsim -voptargs=+acc work.tb

# Add signals to waveform
add wave -r sim:/tb/*

# Run simulation
run -all
