#································································
# Centro de Investigación en Computación - IPN
# Project:	gf180mcu_counter
# File: 	Simulation + Code Coverage Makefile
# Author:	Dr. Benito Granados Rojas
#································································

# ---------------------------------------------------------------
# DEFINE VARIABLES
# ---------------------------------------------------------------
DESIGN_NAME = counter
FC_SHELL= fc_shell
SCRIPT 	= -f scripts/top.tcl

# ---------------------------------------------------------------
# FUSION COMPILER FLOW
# ---------------------------------------------------------------
fusion: clean flow

# ---------------------------------------------------------------
# Clean target
# ---------------------------------------------------------------
clean:
	@echo "+++ Cleaning files 🧹 🧹 🧹"
	rm -rf design.dlib HDL_LIBRARIES .graph_data.txt crte_* default-* fc_command.log fc_output.txt Synopsys_stack_trace* *.gds *.sdf *.v
# ---------------------------------------------------------------
# Implementation
# ---------------------------------------------------------------
flow:
	@echo "+++ Starting Fusion Compiler Flow 🚀 🚀 🚀"
	$(FC_SHELL) $(SCRIPT)

