################################################################################
#
# Created by icc2 write_floorplan on Fri Jun 12 01:56:38 2026
#
################################################################################

set _dirName__0 [file dirname [file normalize [info script]]]

################################################################################
# Rows
################################################################################

cut_row -all

################################################################################
# Pins
################################################################################

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_terminal *

}
if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection  [get_terminals  -quiet *]] > 0}  {
remove_terminal [get_terminals  -quiet *]

}
################################################################################
# Net shapes and vias
################################################################################

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_net_shape *
}

if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection [get_net_shapes *]] > 0} {
remove_net_shape [get_net_shapes *]
}

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_user_shape *
}

if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection [get_user_shapes *]] > 0} {
remove_user_shape [get_user_shapes *]
}

if {![string equal "icc_shell" $synopsys_program_name]} {
remove_via *
}

if {[string equal "icc_shell" $synopsys_program_name] && [sizeof_collection [get_vias *]] > 0} {
remove_via [get_vias *]
}

################################################################################
# Read DEF
################################################################################

set_app_var def_enable_no_legalize_name true
read_def  -snet_no_shape_as_detail_route ${_dirName__0}/floorplan.def

################################################################################
# Site rows cycle and offset attributes
################################################################################

################################################################################
# User attributes of site rows
################################################################################


################################################################################
# Keepouts
################################################################################


################################################################################
# User attributes of cells
################################################################################


################################################################################
# Bounds and user attributes of bound shapes
################################################################################

remove_bounds -all


################################################################################
# User attributes of bounds
################################################################################


################################################################################
# Pin guides
################################################################################

remove_pin_guides -all


################################################################################
# Route guides and their user attributes
################################################################################

remove_route_guide -all

if {[string equal "icc_shell" $synopsys_program_name]} {
}


if {[string equal "icc_shell" $synopsys_program_name]} {
}


################################################################################
# Blockages
################################################################################

remove_placement_blockage -all

################################################################################
# User attributes of blockages
################################################################################

################################################################################
# Voltage areas
################################################################################

remove_voltage_area -all



################################################################################
# User attributes of voltage areas
################################################################################

################################################################################
# I/O guides
################################################################################


################################################################################
# User attributes of I/O guides
################################################################################

################################################################################
# Edit groups
################################################################################

remove_edit_groups -all


################################################################################
# User attributes of edit groups
################################################################################


################################################################################
# Routing corridors
################################################################################

remove_routing_corridor -all


################################################################################
# Tracks and their user attributes
################################################################################

remove_track -all

set track [create_track -layer Metal1 -count 2772 -dir Y -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal1 -count 2777 -dir X -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal2 -count 2772 -dir Y -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal2 -count 2777 -dir X -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal3 -count 2772 -dir Y -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal3 -count 2777 -dir X -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal4 -count 2772 -dir Y -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal4 -count 2777 -dir X -space 0.5600 -coord 0.5200 -return_object]
set track [create_track -layer Metal5 -count 1725 -dir Y -space 0.9000 -coord 0.4000 -return_object]
set track [create_track -layer Metal5 -count 1729 -dir X -space 0.9000 -coord 0.4000 -return_object]

################################################################################
# Terminals/shapes/vias of ports with user attributes
################################################################################

#user attribute definitions from ICC2's terminal
#user attribute definitions from ICC2's shape
#user attribute definitions from ICC2's via
################################################################################
# User attributes of ports
################################################################################


################################################################################
# Shapes and vias of net and their user attributes
################################################################################


################################################################################
# User attributes of pins
################################################################################


################################################################################
# User attributes of nets
################################################################################


################################################################################
# User attributes of current block
################################################################################


