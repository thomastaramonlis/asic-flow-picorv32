set_db init_lib_search_path /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing

set_db init_hdl_search_path /home/t/taramonl/vlsi9a

set_db library slow_vdd1v2_basicCells.lib
set_db lef_library {/mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_tech.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_macro.lef}
read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch

# Sets the optimization effort to 'high' specifically for power reduction during the synthesis process
set_db design_power_effort high
# Directs the tool to focus 100% on Dynamic Power optimization (0.0 ratio) and ignore Leakage Power
set_db opt_leakage_to_dynamic_ratio 0.0

#DFT
# Define the scan architecture to be used
set_db / .dft_scan_style muxed_scan

# Set a prefix for naming DFT-inserted logic/ports
set_db / .dft_prefix SDFF_

# Automatically identify top-level clock ports for test mode
set_db / .dft_identify_top_level_test_clocks true

# Automatically identify reset/set signals for test control
set_db / .dft_identify_test_signals true

# Prevent identifying combinational logic pins as test clocks
set_db / .dft_identify_internal_test_clocks false

# IMPORTANT: Enable mapping of DFFs to Scan-DFFs (SDFF)
set_db / .use_scan_seqs_for_non_dft true

set_db lp_insert_clock_gating true

read_hdl picorv32.v
elaborate picorv32_wb

# Specify scan mapping mode to follow TDRC (Test Design Rule Check)
set_db [get_db designs:picorv32_wb] .dft_scan_map_mode tdrc_pass

# Control shift-enable pin tie-off during initial mapping
set_db [get_db designs:picorv32_wb] .dft_connect_shift_enable_during_mapping tie_off

# Set scan data pins to loopback during functional mapping
set_db [get_db designs:picorv32_wb] .dft_connect_scan_data_pins_during_mapping loopback

# Automate scan output preference
set_db [get_db designs:picorv32_wb] .dft_scan_output_preference auto

check_design
read_sdc restrictions.sdc

# Define and create the Shift Enable (SE) top-level port
define_shift_enable -name se -active high -create_port se

# Define and create the Test Mode signal
define_test_mode -name test_mode -active high -create_port test_mode

# Define the Scan Chain and create SI/SO ports
define_scan_chain -name top_chain -sdi scan_in -sdo scan_out -shift_enable se -create_ports

# Συνδέει το test_mode με τα Clock Gating cells που θα δημιουργηθούν
set_db [get_db designs:picorv32_wb] .lp_clock_gating_test_signal test_mode

check_timing_intent
check_dft_rules > dft_rules_final.txt

# cost groups
define_cost_group -name I2O_group -design picorv32_wb
define_cost_group -name I2R_group -design picorv32_wb
define_cost_group -name R2O_group -design picorv32_wb
define_cost_group -name R2R_group -design picorv32_wb

# path groups
path_group -from [all_inputs]    -to [all_outputs]   -group I2O_group -name I2O
path_group -from [all_inputs]    -to [all_registers] -group I2R_group -name I2R
path_group -from [all_registers] -to [all_outputs]   -group R2O_group -name R2O
path_group -from [all_registers] -to [all_registers] -group R2R_group -name R2R

#synthesis
syn_generic
syn_map

# Connect all scan flip-flops to finalize the scan chains (Stitching)
connect_scan_chains -auto_create_chains

#False Paths
set_false_path -from [get_ports se]
set_false_path -from [get_ports test_mode]
set_false_path -from [get_ports scan_in]
set_false_path -to [get_ports scan_out]

syn_opt

# Generate list of all scan registers (verify SDFF conversion)
report_scan_registers > scan_registers_report.txt

# Report scan configuration and chain paths
report_scan_setup > scan_setup_report.txt
report_scan_chains > scan_chains_final_report.txt

report_clock_gating > clk_gating_report.txt

report_area > area_report.txt
report_gates > gates_report.txt
report_power > power_report.txt
report_timing -group I2O_group > full_timing_report.txt
report_timing -group I2R_group >> full_timing_report.txt
report_timing -group R2O_group >> full_timing_report.txt
report_timing -group R2R_group >> full_timing_report.txt





