#································································
# 						Proyecto Kutsari						#
#································································

# Define variables
DC 			= dc_shell
SYN_SCRIPT 	= scripts/dc_full_sky130.tcl

# Default target
synthesis: clean compile

# Clean target
clean:
	rm -rf *.mr *.log *.pvl *.syn *.svf outputs/*.v outputs/*.ddc alib-52 cksum_dir reports/*.rpt ../constraints/*.sdc ../constraints/*.sdf

# Compile target
compile:
	$(DC) -gui -f $(SYN_SCRIPT)
