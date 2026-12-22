######## This script must be executed inside the fc_run directory ######
######## otherwise, you need to change all paths          ##############

source [file dirname [info script]]/config/setup.tcl

####### Open the block of before step
if {[sizeof_collection [current_lib -quiet]] == 0} {
  open_lib $DESIGN_LIBRARY
} else {
  close_blocks -purge -force [get_blocks]
}
open_block floorplan

###### Select the requiered cores
set_host_options -max_cores	16

##### Adjust clock optimizations related to latency for reducing or increasing
set_app_options -name ccd.max_prepone -value 2.4
set_app_options -name ccd.max_postpone -value 0.8


#Runs synthesis, placement, and optimization on the current design
compile_fusion

### Save the current block
save_block -as synthesis