######## This script must be executed inside the fc_run directory ######
######## otherwise, you need to change all paths          ##############

source [file dirname [info script]]/config/setup.tcl

####### Open the block of before step
if {[sizeof_collection [current_lib -quiet]] == 0} {
  open_lib $DESIGN_LIBRARY
} else {
  close_blocks -purge -force [get_blocks]
}
open_block route

###### Select the requiered cores
set_host_options -max_cores	16

############## Insert fillers ################
set DCAP_CELLS [get_object_name [sort_collection -descending [get_lib_cells *mcu${STDCELL_TRACK_SIZE}t5v0__fillcap*] area]]
set FILL_CELLS [get_object_name [sort_collection -descending [get_lib_cells *mcu${STDCELL_TRACK_SIZE}t5v0__fill_*] area]]

create_stdcell_fillers -lib_cell $DCAP_CELLS -type_utilization {{$DCAP_CELLS} 15}
create_stdcell_fillers -lib_cell $FILL_CELLS

connect_pg_net

##### Perform detail routing on the block
route_detail -incremental true

######## Save the final netlist in Verilog format
change_names -rules verilog
write_verilog ${TOP_MODULE}.v

############# Merge all GDS cells with the current design 
set GDS_PATH /home/share/gf180mcuD/libs/gds
set GDS_FILE_LIST [list \
	{*}[exec find $GDS_PATH/gf180mcu_fd_sc_mcu7t5v0/ -name "*.gds"] \
	{*}[exec find $GDS_PATH/gf180mcu_fd_io/ -name "*5lm.gds"]]

########### Write the final GDS    	]
write_gds -merge_files $GDS_FILE_LIST -merge_gds_top_cell top -long_names  ${TOP_MODULE}.gds


save_block -as finish
