#································································
# Centro de Investigación en Computación - IPN
# Project:	DESIGN_NAME
# File: 	Logic Synthesis TCL Script
# Author:	Dr. Benito Granados Rojas
#································································

#----------------------------------------------------------------
# Search Path and Logic Library Setup
#----------------------------------------------------------------
set DESIGN_NAME "fifo16"
set PDK_NAME "gf180mcu"

set_app_var search_path "$search_path . ../rtl /home/share/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/db"

set_app_var target_library "gf180mcu_fd_sc_mcu7t5v0__tt_025C_1v80.db"
#							gf180mcu_fd_sc_mcu7t5v0__ff_125C_1v98.db\
#							gf180mcu_fd_sc_mcu7t5v0__ff_125C_3v60.db\
#							gf180mcu_fd_sc_mcu7t5v0__ff_125C_5v50.db\
#							gf180mcu_fd_sc_mcu7t5v0__ff_n40C_1v98.db\
#							gf180mcu_fd_sc_mcu7t5v0__ff_n40C_3v60.db\
#							gf180mcu_fd_sc_mcu7t5v0__ff_n40C_5v50.db\
#							gf180mcu_fd_sc_mcu7t5v0__ss_125C_1v62.db\
#							gf180mcu_fd_sc_mcu7t5v0__ss_125C_3v00.db\
#							gf180mcu_fd_sc_mcu7t5v0__ss_125C_4v50.db\
#							gf180mcu_fd_sc_mcu7t5v0__ss_n40C_1v62.db\
#							gf180mcu_fd_sc_mcu7t5v0__ss_n40C_3v00.db\
#							gf180mcu_fd_sc_mcu7t5v0__ss_n40C_4v50.db\
#							gf180mcu_fd_sc_mcu7t5v0__tt_025C_1v80.db\
#							gf180mcu_fd_sc_mcu7t5v0__tt_025C_3v30.db\
#							gf180mcu_fd_sc_mcu7t5v0__tt_025C_5v00.db"
							
set_app_var link_library "* $target_library"
#----------------------------------------------------------------
# RTL Reading and Link
#----------------------------------------------------------------

#analyze -format sverilog [glob "/path/to/rtl/files/folder/*.sv"]
analyze -format sverilog {fifo16.sv fifo_ram.sv}
elaborate ${DESIGN_NAME} -parameters "DATA_WIDTH=32, DEPTH=16"

link

#----------------------------------------------------------------
# Constraints Setup
#----------------------------------------------------------------

set clk_val 100
create_clock 			-period 		[expr $clk_val] 		[get_ports clk]
set_clock_uncertainty 	-setup 			[expr $clk_val*0.1] 	[get_clocks clk]
set_clock_transition 	-max 			[expr $clk_val*0.1] 	[get_clocks  clk]
set_clock_latency 		-source -max 	[expr $clk_val*0.05] 	[get_clocks clk]
set_clock_latency 		-max 			[expr $clk_val*0.03]	[get_clocks clk]
set_input_delay 		-max 			[expr $clk_val*0.05]	-clock clk 	[remove_from_collection [all_inputs]  clk]
set_input_delay 		-min 			[expr $clk_val*0.01]	-clock clk 	[remove_from_collection [all_inputs]  clk]
set_output_delay 		-max 			[expr $clk_val*0.05]	-clock clk 	[all_outputs]
set_load 				-max 			[expr {40.0/1000.0}]	[all_outputs]
set_input_transition 	-min 			[expr $clk_val*0.01]	[all_inputs]
set_input_transition 	-max 			[expr $clk_val*0.1]		[all_inputs]

#----------------------------------------------------------------
# Pre-compile Reports
#----------------------------------------------------------------

report_clock > reports/report_clock_${PDK_NAME}.rpt
report_clock -skew > reports/report_clock_${PDK_NAME}.rpt
report_port -verbose > reports/report_port_${PDK_NAME}.rpt
check_timing
check_design

#----------------------------------------------------------------
# Compile/Synthesis
#----------------------------------------------------------------

compile_ultra -no_autoungroup -incremental
optimize_netlist -area

#----------------------------------------------------------------
# Post-compile Reports
#----------------------------------------------------------------

report_area > reports/report_area_${PDK_NAME}.rpt
report_qor > reports/report_qor_${PDK_NAME}.rpt
report_constraint -all_violators > reports/report_constraints_${PDK_NAME}.rpt
report_timing > reports/report_timing_${PDK_NAME}.rpt
report_power > reports/report_power_${PDK_NAME}.rpt

#----------------------------------------------------------------
# Save Design
#----------------------------------------------------------------

write_file -format verilog -hier -out outputs/mapped_${DESIGN_NAME}_${PDK_NAME}.v
write_file -format ddc -hier -out outputs/mapped_${DESIGN_NAME}_${PDK_NAME}.ddc

write_sdf -version 2.1 ../constraints/mapped_${DESIGN_NAME}_${PDK_NAME}.sdf
write_sdc -version 2.2 ../constraints/mapped_${DESIGN_NAME}_${PDK_NAME}.sdc

#----------------------------------------------------------------
# Check Design
#----------------------------------------------------------------

check_design

return
exit
