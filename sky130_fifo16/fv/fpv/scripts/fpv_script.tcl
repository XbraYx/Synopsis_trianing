#································································
# Centro de Investigación en Computación - IPN
# Project:	DESIGN_NAME
# File: 	Formal Properties Verification Script
# Author:	Dr. Benito Granados Rojas | Proyecto Kutsari
#································································

#----------------------------------------------------------------
# Search Path and Logic Library Setup
#----------------------------------------------------------------
set DESIGN_NAME "fifo16"

set INPUTS_DIR "/home/temporal11/digitalDesign/sky130_fifo16/rtl"

#----------------------------------------------------------------
# Analyze RTL & Properties
#----------------------------------------------------------------
set_fml_appmode FPV

#

analyze -vcs $INPUTS_DIR/fifo_ram.sv -format sverilog

analyze -vcs $INPUTS_DIR/fifo16.sv -format sverilog

analyze -format sverilog fpv_properties_tb.sv

#----------------------------------------------------------------
# ELABORATE
#----------------------------------------------------------------
elaborate $DESIGN_NAME -parameters {DATA_WIDTH=32, DEPTH=16} -sva

create_clock -name clk {clk} -period 10

create_reset rst -async -sense low

#----------------------------------------------------------------
# Run Verification
#----------------------------------------------------------------

check_fv
