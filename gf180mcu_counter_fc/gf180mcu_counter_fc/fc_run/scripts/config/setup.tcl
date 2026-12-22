### Set paths to useful directories
set SCRIPT_DIR [file normalize [file dirname [info script]]/..]
set REPO_DIR   [file normalize $SCRIPT_DIR/..]

#### Design library name
set DESIGN_LIBRARY design.dlib

### Top  module name (with PADS instantiation)
set TOP_MODULE      top

### Clock PAD for timing analysis
set CLOCK_PORT_NAME clk_pad

### Requiered clock (ns)
set CLOCK_PERIOD    100

### Path to technology data for gf180mcu
set GF180MCU_PATH  /home/share/gf180mcuD/libs

#### Track size of logic cells (7 or 9 are available)
set STDCELL_TRACK_SIZE 7

set TECH_FILE $GF180MCU_PATH/tf/gf180mcu_1P5M_1TM.tf

set REFERENCE_LIBRARY [list \
    $GF180MCU_PATH/ndm/gf180mcu_fd_sc_mcu${STDCELL_TRACK_SIZE}t5v0.ndm \
    $GF180MCU_PATH/ndm/gf180mcu_fd_io_1P5M_1TM.ndm \
]

# Define the set of cells eligible for Clock Tree Synthesis (CTS)s such as
# - integrated clock gating cells (*icg*)
# - clock buffers/drivers (*clk*)
# - latches (*lat*)
# - flip-flops (*dff*)
set CTS_CELLS  {*/*clk* */*icg* */*lat* */*dff*}
