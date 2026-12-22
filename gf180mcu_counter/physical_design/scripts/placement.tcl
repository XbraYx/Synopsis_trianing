# -> 
set_app_options -name place.coarse.continue_on_missing_scandef -value true

# Your design needs to change the congestion effort? Please try...
set_app_options -name place_opt.place.congestion_effort -value high

redirect -file ${REPORTS_DIR}/DP.check_design.rpt -tee {check_design -checks pre_placement_stage}

#································································
# BLOCKAGES
#································································
#create_placement_blockage -type hard -boundary {{385 352} {385 370} {413 370} {413 352}}
#create_placement_blockage -type soft -boundary {{0 0} {0 100} {100 100} {100 0}}
#create_placement_blockage -type partial -boundary {{380 380} {0 0} {0 0} {0 0}} -block porcental 50

place_opt

redirect -file ${REPORTS_DIR}/PO.timing.rpt {report_timing -nets -capacitance -attributes -physical -nosplit}
redirect -file ${REPORTS_DIR}/PO.qor.rpt {report_qor}
redirect -file ${REPORTS_DIR}/PO.congestion.rpt {report_congestion -mode summary}

