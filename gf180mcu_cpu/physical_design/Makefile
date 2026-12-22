#································································
# 						Proyecto Kutsari						#
#································································

# Define variables
ICC2 = icc2_shell
ICC2_SCRIPT = scripts/icc2_full_gf180mcu.tcl


# Default target
pnr: clean implementation

# Clean target
clean:
	rm -rf  *.log *.svf *.ems *.txt floorplan pgroute_output legalizer_debug_plots lib_icc2 reports/*.rpt outputs/*.* signoff_check_drc_live_run work_dir

# Compile target
implementation:
	$(ICC2) -f $(ICC2_SCRIPT)
