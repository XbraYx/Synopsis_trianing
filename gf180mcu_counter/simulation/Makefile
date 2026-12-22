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
VCS 		= vcs
VLOGAN 		= vlogan
VCS_OPTS 	= -full64 -debug_access+all -kdb -sverilog 
RTL_FILES 	= -f rtl_files.txt
TB_FILES 	= $(DESIGN_NAME)_tb.sv
SIMV 		= simv
DUMPFILE 	:= ./waveform.fsdb

# ---------------------------------------------------------------
# VERILOG ANALYSIS (VLOGAN)
# ---------------------------------------------------------------
# Default analysis target
vlogan:
	$(VLOGAN) $(VCS_OPTS) $(TB_FILES) $(RTL_FILES)

# ---------------------------------------------------------------
# VCS SIMULATION
# ---------------------------------------------------------------
# Default simulation target
simulation: clean compile test
# Clean target
clean:
	rm -rf simv* csrc verdi* novas* ucli.key ucli.key *.log AN.DB .vcs* .inter* inter.fsdb work.lib++ urgReport vdCovLog vdCov.* .fsm*
# Compile target
compile:
	$(VCS) $(VCS_OPTS) $(TB_FILES) $(RTL_FILES) -R
# Simulate target
test:
ifeq ($(wildcard $(DUMPFILE)),)
	@echo "+++ dumpfile $(DUMPFILE) cannot be found ❌ ❌ ❌"
	./$(SIMV) -gui 
else
	@echo "+++ dumpfile $(DUMPFILE) found ✅ ✅ ✅"
	verdi -ssf $(DUMPFILE) -sswr ${DESIGN_NAME}.rc
endif
# ---------------------------------------------------------------
# COVERAGE
# ---------------------------------------------------------------
# Default coverage target
coverage: clean cov_compile cov_run cov verdi_report
# Coverage target compile
cov_compile:
	$(VCS) $(VCS_OPTS) -cm fsm+line+tgl+branch -sverilog $(TB_FILES) $(RTL_FILES) -l comp.log
# Run coverage
cov_run:
	./$(SIMV) -cm fsm+line+tgl+branch -l run.log
# Coverage reports
cov:
	urg -dir simv.vdb -format both 
verdi_report:
	verdi -cov -covdir simv.vdb
firefox_report:
	firefox urgReport/tests.html &

