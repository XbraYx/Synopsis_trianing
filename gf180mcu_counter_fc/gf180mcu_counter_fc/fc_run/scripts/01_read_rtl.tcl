######## This script must be executed inside the fc_run directory ######
######## otherwise, you need to change all paths          ######

###### Load the main setup
source [file dirname [info script]]/config/setup.tcl

###### Select the requiered cores
set_host_options -max_cores	16

##### Delete library if exist to avoid errors in FC
if {[file exists $DESIGN_LIBRARY]} {
  file delete -force $DESIGN_LIBRARY
}

### Create the lib design named desing.lib
create_lib $DESIGN_LIBRARY -technology $TECH_FILE -ref_libs $REFERENCE_LIBRARY 

#### Read RTL design
analyze -format sverilog -vcs "-F $SCRIPT_DIR/../source.txt"

elaborate $TOP_MODULE
set_top_module

#### Load the tech setup
source -e $SCRIPT_DIR/config/tech_setup.tcl

#### Multi-Corner Multi-Mode (MCMM) configuration
source -e $SCRIPT_DIR/config/mcmm.tcl

#### Report_utilization config
create_utilization_configuration overall  -exclude io_cells
create_utilization_configuration stdcells -exclude { hard_macros macro_keepouts soft_macros io_cells hard_blockages soft_blockages }

### Save the current block
save_block -as read_rtl
