#->
#································································
# 						Proyecto Kutsari						#
#································································

#----------------------------------------------------------------
# Search Path and Logic Library Setup
#----------------------------------------------------------------
set DESIGN_NAME "cpu"
set INPUTS_DIR	"/home/temporal11/digitalDesign/gf180mcu_cpu/rtl"

#----------------------------------------------------------------
# Analyze RTL & Properties
#----------------------------------------------------------------
set_fml_appmode FPV 
#
analyze -format sverilog -vcs $INPUTS_DIR/ALU.sv 
analyze -format sverilog -vcs $INPUTS_DIR/control.sv
analyze -format sverilog -vcs $INPUTS_DIR/memory.sv
analyze -format sverilog -vcs $INPUTS_DIR/reg_en.sv
analyze -format sverilog -vcs $INPUTS_DIR/${DESIGN_NAME}.sv 
#
analyze -format sverilog fpv_properties_tb.sv 

#----------------------------------------------------------------
# ELABORATE
#----------------------------------------------------------------
elaborate $DESIGN_NAME -parameters WIDTH=8 -parameters MEM_DEPTH=256 -sva
create_clock -name clk {clk} -period 10
create_reset rst -async -sense low

#----------------------------------------------------------------
# Run Verification
#----------------------------------------------------------------
check_fv
start_gui

