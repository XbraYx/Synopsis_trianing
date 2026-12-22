######## This script must be executed inside the fc_run directory ######
######## otherwise, you need to change all paths          ##############

#### Open the setup script
source [file dirname [info script]]/config/setup.tcl

####### Open the block of before step
if {[sizeof_collection [current_lib -quiet]] == 0} {
  open_lib $DESIGN_LIBRARY
} else {
  close_blocks -purge -force [get_blocks]
}
open_block cts

###### Select the requiered cores
set_host_options -max_cores	16

##### Perform all routing stages in one step
route_auto

##### Perform detail routing on the block
route_detail -incremental true

### Save the current block
save_block -as route