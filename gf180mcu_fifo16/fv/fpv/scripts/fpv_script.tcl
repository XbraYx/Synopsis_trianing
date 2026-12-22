#->
#································································
# 						Proyecto Kutsari						#
#································································

#----------------------------------------------------------------
# Search Path and Logic Library Setup
#----------------------------------------------------------------
set DESIGN_NAME "fifo16"
set INPUTS_DIR	"/home/bgranados/curso_synopsys/sky130_fifo16/rtl"

#----------------------------------------------------------------
# Analyze RTL & Properties
#----------------------------------------------------------------
set_fml_appmode FPV 
#
analyze -format sverilog -vcs $INPUTS_DIR/fifo_ram.sv 
analyze -format sverilog -vcs $INPUTS_DIR/${DESIGN_NAME}.sv 
#
analyze -format sverilog fpv_properties_tb.sv 

#----------------------------------------------------------------
# ELABORATE
#----------------------------------------------------------------
elaborate $DESIGN_NAME -parameters DATA_WIDTH=32 -sva
create_clock -name clk {clk} -period 10
create_reset rst -async -sense low

#----------------------------------------------------------------
# Run Verification
#----------------------------------------------------------------
check_fv
start_gui

