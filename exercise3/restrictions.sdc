# CLK WITH 250MHZ AND 50% DUTY CYCLE
create_clock -name clk -period 2.5 -waveform {0 1.25} [get_ports wb_clk_i]

# 200ps LATENCY IN CLK SOURCE here it is ns
set_clock_latency -source 0.2 [get_clocks clk]

# CLOCK UNCERTAINTY 20ps generally
set_clock_uncertainty 0.02 [get_clocks clk]

# CLOCK SKEW 1% OF T
set_clock_transition 0.025 [get_clocks clk]

# HELPFUL DEFINITIONS
set all_inputs [get_ports -filter {direction == "in"}]
set all_outputs [get_ports -filter {direction == "out"}]
set inputs_excl_clk [remove_from_collection $all_inputs [get_ports wb_clk_i]]

# OUTPUT DELAY SETUP
set_output_delay -max 0.5 -clock clk -source_latency_included $all_outputs

# OUTPUT DELAY HOLD
set_output_delay -min 0.25 -clock clk -source_latency_included $all_outputs

# OUTPUT LOAD SETUP
set_load -max 0.3 $all_outputs

# OUTPUT LOAD HOLD
set_load -min 0.04 $all_outputs

# INPUT DELAY SETUP
set_input_delay -max 0.5 -clock clk -source_latency_included $inputs_excl_clk

# INPUT DELAY HOLD
set_input_delay -min 0.25 -clock clk -source_latency_included $inputs_excl_clk

# Setup analysis:
set_driving_cell -lib_cell BUFX2 -max $inputs_excl_clk

# Hold analysis:
set_driving_cell -lib_cell BUFX8 -min $inputs_excl_clk
