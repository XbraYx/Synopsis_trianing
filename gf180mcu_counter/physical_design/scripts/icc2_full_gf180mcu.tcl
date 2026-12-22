#································································
# Design Library                                   ⚙️  ⚙️  ⚙️
#································································

set REPORTS_DIR "reports"
set INPUTS_DIR "../synthesis/outputs"
set CONSTRAINTS_DIR "../constraints"
set OUTPUTS_DIR "outputs"
set DESIGN_NAME "counter"
source scripts/setup.tcl -echo

# Waive some non critical messages
set_msg -limit 1 ZRT-030
suppress_message {TECH-002 TECH-026 TECH-034}
suppress_message {TLUP-011}
suppress_message {ATTR-12}
suppress_message {NDMUI-136}

create_lib -technology $TECH_FILE -ref_libs $NDM_REFERENCE_LIBRARY $NDM_DESIGN_LIBRARY 

#································································
# Design Setup                                      ⚙️  ⚙️  ⚙️
#································································

read_verilog ${INPUTS_DIR}/mapped_counter_gf180mcu.v

#································································
# Scenario Setup                                    ⚙️  ⚙️  ⚙️
#································································

create_corner "typical"
read_parasitic_tech  -tlup ${TLUPLUS_FILE} -layermap ${MAP_FILE} -name nominal
set_parasitic_parameters -early_spec nominal -late_spec nominal -corner typical

set_process_label "tt"
set_voltage 3.3
set_temperature 25
#redirect -file ./reports/connect_pg.rpt {connect_pg_net -auto -verbose}
create_mode functional 
create_scenario -mode "functional" -name "functional_typical" -corner typical
report_pvt

set_msg -limit 1 CSTR-021
read_sdc ${CONSTRAINTS_DIR}/mapped_counter_gf180mcu.sdc

#································································
# Floorplan                                        📐 📐 📐 
#································································

source scripts/floorplan.tcl -echo
check_physical_constraints
save_block -as floorplan_done 

#································································
# Placement                                        📦 📦 📦
#································································

source scripts/placement.tcl -echo
save_block -as placement_done

#································································
# CTS                                               ⌛️  ⌛️  ⌛️
#································································

source scripts/cts.tcl -echo
save_block -as cts_done

#································································
# Route                                             🔀 🔀 🔀
#································································

source scripts/route.tcl -echo
save_block -as route_done

#································································
# Chip Finish                                       🔍 🔍 🔍 
#································································

source scripts/finish.tcl -echo
save_block -as finish_done

#································································
# Check Design                                      ✅  ✅  ✅
#································································

check_legality
check_routes

#································································
# Write GDSII                                      💾 💾 💾
#································································

#write_gds -library lib_icc2 -design finish_done -units 1000 outputs/${DESIGN_NAME}_finish_done.gds
#write_verilog -exclude {cover_cells well_tap_cells filler_cells end_cap_cells} outputs/${DESIGN_NAME}_finish_done.v

start_gui