set_db init_lib_search_path /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/timing

set_db init_hdl_search_path /home/t/taramonl/vlsi7

set_db library fast_vdd1v2_basicCells.lib
set_db lef_library {/mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_tech.lef /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/lef/gsclib045_macro.lef}
read_qrc /mnt/apps/prebuilt/eda/designkits/GPDK/gsclib045/lan/flow/t1u1/reference_libs/GPDK045/gsclib045_svt_v4.4/gsclib045/qrc/qx/gpdk045.tch

read_hdl picorv32.v
elaborate picorv32_wb

# Verification rtl vs elab step
write_netlist -lec > elab.v
write_do_lec -top picorv32_wb -golden_design rtl -revised_design elab.v \
-log_file rtl_elab.lec.log > rtl_elab.do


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

# Verification elab vs generic step
write_netlist -lec > generic.v

syn_map

# Verification generic vs map step
write_netlist -lec > map.v

syn_opt

# Verification generic vs opt step
write_netlist -lec > opt.v
write_do_lec -top picorv32_wb -golden_design rtl -revised_design opt.v \
-log_file rtl_opt.lec.log > rtl_opt.do

report_area > area_report.txt
report_gates > gates_report.txt
report_power > power_report.txt
report_timing -group I2O_group > full_timing_report.txt
report_timing -group I2R_group >> full_timing_report.txt
report_timing -group R2O_group >> full_timing_report.txt
report_timing -group R2R_group >> full_timing_report.txt





