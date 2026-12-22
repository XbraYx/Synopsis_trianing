#································································
# Centro de Investigación en Computación - IPN
# Project:	DESIGN_NAME
# File: 	Logic Synthesis Makefile
# Author:	Dr. Benito Granados Rojas
#································································

# Define variables
DC 			= dc_shell
SYN_SCRIPT 	= scripts/dc_full_gf180mcu.tcl

# Default target
synthesis: clean run

# Clean target
clean:
	rm -rf *.mr *.log *.pvl *.syn *.svf outputs/*.v outputs/*.ddc alib-52 cksum_dir reports/*.rpt ../constraints/*.sdc ../constraints/*.sdf

# Compile target
run:
	$(DC) -f $(SYN_SCRIPT)
