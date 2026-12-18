set_db init_lib_search_path /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing

set_db init_hdl_search_path /home/t/taramonl/vlsi2a

set_db library fast_vdd1v2_basicCells.lib
set_db lef_library {/mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_tech.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_macro.lef}
read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch


#allages gia tin ask 2

# Sets the optimization effort to 'high' specifically for power reduction during the synthesis process
set_db design_power_effort high
# Directs the tool to focus 100% on Dynamic Power optimization (0.0 ratio) and ignore Leakage Power
set_db opt_leakage_to_dynamic_ratio 0.0

read_hdl picorv32.v
elaborate picorv32_wb
set_db / .use_scan_seqs_for_non_dft false
check_design
read_sdc restrictions.sdc
check_timing_intent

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
syn_opt

report_area > area_report.txt
report_gates > gates_report.txt
report_power > power_report.txt
report_timing -group I2O_group > full_timing_report.txt
report_timing -group I2R_group >> full_timing_report.txt
report_timing -group R2O_group >> full_timing_report.txt
report_timing -group R2R_group >> full_timing_report.txt





