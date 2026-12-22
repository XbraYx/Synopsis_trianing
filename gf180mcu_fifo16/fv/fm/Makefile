#································································
# 						Proyecto Kutsari						#
#································································

# Define variables
FM = fm_shell
FM_SCRIPT = scripts/fm_script.tcl

# Default target
all: clean eqcheck

# Clean target
clean:
	rm -rf FM_INFO formality_svf *.log

# Compile target
eqcheck:
	$(FM) -f $(FM_SCRIPT)

build:
	fm_mk_script -o scripts/fm_script.tcl "../../synthesis/default.svf"
