#································································
# Centro de Investigación en Computación - IPN
# Project:	gf180mcu_$(DESIGN_NAME)
# File: 	Simulation + Code Coverage Makefile
# Author:	Dr. Benito Granados Rojas
#································································

# ---------------------------------------------------------------
# DEFINE VARIABLES
# ---------------------------------------------------------------
DESIGN_NAME = fifo16
VCS 		= vcs
VCS_OPTS 	= -full64 -debug_access+all -kdb -sverilog 
NETLIST		= ../synthesis/outputs/mapped_$(DESIGN_NAME)_gf180mcu.v
TB_FILES 	= gls_$(DESIGN_NAME)_tb.sv
PDK_FILES 	= /home/share/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog/*.v
SIMV 		= simv
DUMPFILE 	:= ./waveform.fsdb


# ---------------------------------------------------------------
# VCS SIMULATION
# ---------------------------------------------------------------
# Default simulation target
gls: clean compile test
# Clean target
clean:
	rm -rf simv* csrc verdi* novas* ucli.key ucli.key *.log AN.DB .vcs* .inter* inter.fsdb work.lib++ urgReport vdCovLog vdCov.* .fsm*
# Compile target
compile:
	$(VCS) $(VCS_OPTS) $(TB_FILES) $(PDK_FILES)  $(NETLIST) -R
# Simulate target
test:
ifeq ($(wildcard $(DUMPFILE)),)
	@echo "+++ dumpfile $(DUMPFILE) cannot be found ❌ ❌ ❌"
	./$(SIMV) -gui 
else
	@echo "+++ dumpfile $(DUMPFILE) found ✅ ✅ ✅"
	verdi -ssf $(DUMPFILE) -sswr ${DESIGN_NAME}.rc
endif


