######## This script must be executed inside the fc_run directory ######
######## otherwise, you need to change all paths          ##############

source [file dirname [info script]]/config/setup.tcl

####### Open the block of before step
if {[sizeof_collection [current_lib -quiet]] == 0} {
  open_lib $DESIGN_LIBRARY
} else {
  close_blocks -purge -force [get_blocks]
}
open_block read_rtl

###### Select the requiered cores
set_host_options -max_cores	16

### Specify the site def (cells size) to be used in floorplan,
###  this value is specify in .tf
set SITE_DEF unit7t
if {$STDCELL_TRACK_SIZE == 9} {
    set SITE_DEF unit9t
}

#### Create the initial floorplan
initialize_floorplan \
    -control_type die -side_length {2935 2935} \
    -core_offset {400.14 401.26} -site_def $SITE_DEF

### Create corners from library cels
foreach idx {0 1 2 3} {
    create_cell corner_$idx *_io_*/*cor
}

create_io_ring -name io_ring -corner_height 355

#### Specify the power pads related to the library cells
set_power_io_constraints \
    -reference_cell {gf180mcu_fd_io__dvdd gf180mcu_fd_io__dvss} \
    -ratio {{4 gf180mcu_fd_io__dvdd} {4 gf180mcu_fd_io__dvss}}

#### Placement of I/O cells
place_io

#### Insert I/O fillers
create_io_filler_cells -reference_cells {gf180mcu_fd_io__fill10 gf180mcu_fd_io__fill5 gf180mcu_fd_io__fill1} -overlap_cells gf180mcu_fd_io__fillnc

set BOUNDARY_CELL [get_lib_cells *mcu${STDCELL_TRACK_SIZE}t5v0__endcap]
set TAP_CELL      [get_lib_cells *mcu${STDCELL_TRACK_SIZE}t5v0__filltie]

set_boundary_cell_rules -left_boundary_cell $BOUNDARY_CELL -right_boundary_cell $BOUNDARY_CELL
compile_targeted_boundary_cells -all_targets

##### This option resolves placement conflics, for example overlaps of cells, problems with align etc
set_app_options -name place.legalize.enable_advanced_legalizer -value true

### Insert tap cells in the current block to form a two-dimensional array structure
create_tap_cells -lib_cell $TAP_CELL -pattern stagger -distance 39.72

#### Open the power_grid script
source -e $SCRIPT_DIR/config/power_grid.tcl

### Save current block
save_block -as floorplan