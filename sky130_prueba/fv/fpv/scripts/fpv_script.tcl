#································································
# Centro de Investigación en Computación - IPN
# Project:	DESIGN_NAME
# File: 	Formal Properties Verification Script
# Author:	Dr. Benito Granados Rojas | Proyecto Kutsari
#································································

#----------------------------------------------------------------
# Search Path and Logic Library Setup
#----------------------------------------------------------------
set DESIGN_NAME "prueba"

set INPUTS_DIR "/home/temporal11/digitalDesign/sky130_prueba/rtl"

#----------------------------------------------------------------
# Analyze RTL & Properties
#----------------------------------------------------------------
set_fml_appmode FPV

#

analyze -vcs /home/temporal11/digitalDesign/sky130_prueba/rtl/prueba.sv -format sverilog

analyze -format sverilog /home/temporal11/digitalDesign/sky130_prueba/fv/fpv/fpv_properties_tb.sv

#----------------------------------------------------------------
# ELABORATE
#----------------------------------------------------------------
elaborate $DESIGN_NAME -sva

create_clock -name clk {clk} -period 10

create_reset rst -async -sense low

#----------------------------------------------------------------
# Run Verification
#----------------------------------------------------------------

check_fv
