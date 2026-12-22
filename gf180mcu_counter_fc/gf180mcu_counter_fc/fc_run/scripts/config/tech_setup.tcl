#### Read parasitic models files
read_parasitic_tech -name nominal \
    -layermap $GF180MCU_PATH/tluplus/gf180mcu_1P5M_11K.layermap \
    -tlup $GF180MCU_PATH/tluplus/gf180mcu_1P5M_11K_nom.nxtgrd

##### Set the routing directions for each metal layer
set_attribute [get_layers {Metal1 Metal3 Metal5 }] routing_direction horizontal
set_attribute [get_layers {Metal2 Metal4        }] routing_direction vertical

##### Align the routing tracks with the pins of selected size cells (7 or 9)
set_attribute [get_layers -filter "mask_name =~ metal*"] track_offset 0.28

##### Configure diode insertions
define_antenna_rule -mode 4 -diode_mode 2 -metal_ratio 400 -cut_ratio 20

##### Specify the gate size used for ports during antenna analysis
set_app_options -name route.detail.default_port_external_gate_size -value 0.0