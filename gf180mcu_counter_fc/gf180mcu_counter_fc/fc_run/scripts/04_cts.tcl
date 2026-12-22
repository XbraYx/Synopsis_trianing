######## This script must be executed inside the fc_run directory ######
######## otherwise, you need to change all paths          ##############

source [file dirname [info script]]/config/setup.tcl

####### Open the block of before step
if {[sizeof_collection [current_lib -quiet]] == 0} {
  open_lib $DESIGN_LIBRARY
} else {
  close_blocks -purge -force [get_blocks]
}
open_block synthesis
###### Select the requiered cores
set_host_options -max_cores	16

####### Set clock uncertainty for timing analysis
foreach s [get_attribute [get_scenarios] -name name] {
  current_scenario $s
  set_clock_uncertainty -setup 0.7 [get_clocks clock]
}

##### Set cells that can be used for CTS
set_lib_cell_purpose -exclude cts [get_lib_cells]
set_lib_cell_purpose -include cts [get_lib_cells $CTS_CELLS]

##Synthesizes and routes the clocks in the current block and then further optimizes the
## design based on the propagated clock latencies.
clock_opt

### Save the current block
save_block -as cts