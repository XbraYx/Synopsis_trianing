#································································
# Centro de Investigación en Computación - IPN
# Project:	DESIGN_NAME
# File: 	Formal Properties Verification Makefile
# Author:	Dr. Benito Granados Rojas | Proyecto Kutsari
#································································

# Define variables
DESIGN_NAME = prueba
VCF 		= vcf
FPV_SCRIPT 	= scripts/fpv_script.tcl

# Default target
fpv: clean fpv_check

# Clean
clean: 
	rm -rf vcst_rtdb reports/*.rtp novas* *.log AN.DB csrc $(DESIGN_NAME)_learn_dir genfv_rtdb vcst_rtdb *.bak verdiLog .vc* genfv* novas* *.h 

# Formal Properties Verification
fpv_check:
	$(VCF) -gui -f $(FPV_SCRIPT)
