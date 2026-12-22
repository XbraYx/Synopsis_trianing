#································································
# Centro de Investigación en Computación - IPN
# Project:	DESIGN_NAME
# File: 	Formal Properties Verification Script
# Author:	Dr. Benito Granados Rojas
#································································

#----------------------------------------------------------------
# Search Path and Logic Library Setup
#----------------------------------------------------------------
set DESIGN_NAME "counter"
set INPUTS_DIR	"../../rtl"

#----------------------------------------------------------------
# Analyze RTL & Properties
#----------------------------------------------------------------
set_fml_appmode FPV 
#
analyze -format sverilog -vcs $INPUTS_DIR/${DESIGN_NAME}.sv 
#
analyze -format sverilog fpv_properties_tb.sv 

#----------------------------------------------------------------
# ELABORATE
#----------------------------------------------------------------
elaborate $DESIGN_NAME -parameters DATA_WIDTH=8 -sva
create_clock -name clk {clk} -period 10
create_reset rst -async -sense low

#----------------------------------------------------------------
# Run Verification
#----------------------------------------------------------------
check_fv
start_gui

