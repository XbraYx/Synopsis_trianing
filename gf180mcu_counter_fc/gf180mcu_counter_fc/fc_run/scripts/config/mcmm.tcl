#### Remove all MCMM configuration if exists
remove_scenarios -all
remove_corners -all
remove_modes -all

####### MCMM configuration

### It needs: 
## - Process (slow, typical, fast)
## - Voltage
## - Temperatue

create_corner slow
set_process_label ss
set_voltage 3.0
set_temperature 125

create_corner typical
set_process_label tt
set_voltage 3.3
set_temperature 25

create_corner fast
set_process_label ff
set_voltage 3.6
set_temperature -40

######  Creates a mode in the current design. Modes are used to 
######     contain a set of constraints environment for the design
create_mode mod1

create_scenario -name slow -mode mod1 -corner slow
create_scenario -name typical -mode mod1 -corner typical
create_scenario -name fast -mode mod1 -corner fast

#### Setup for corners, modes and scenarios

foreach_in_collection c [get_corners] {
    current_corner $c
    set_parasitic_parameters -early_spec nominal -late_spec nominal
}

set_scenario_status -all  -hold false -dynamic_power false -leakage_power false -cell_em false -signal_em false {typical slow}
set_scenario_status -none -hold true  -dynamic_power true  -leakage_power true  -cell_em true  -signal_em true  {fast}

current_mode mod1

#### Create basic timing constraints
create_clock -name clock -period $CLOCK_PERIOD [get_port $CLOCK_PORT_NAME]

set_input_delay  -mode mod1 -clock clock [expr 0.1*$CLOCK_PERIOD] [all_inputs -exclude_clock_ports]
set_output_delay -mode mod1 -clock clock [expr 0.1*$CLOCK_PERIOD] [all_outputs]

set_clock_uncertainty -mode mod1 -setup 1.0 [get_clocks clock]
set_clock_uncertainty -mode mod1 -hold  0.5 [get_clocks clock]