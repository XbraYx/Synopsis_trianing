verdiWindowResize -win $_vdCoverage_1 "510" "190" "900" "700"
gui_set_pref_value -category {coveragesetting} -key {geninfodumping} -value 1
gui_exclusion -set_force true
verdiSetFont  -font  {DejaVu Sans}  -size  12
verdiSetFont -font "DejaVu Sans" -size "12"
gui_assert_mode -mode flat
gui_class_mode -mode hier
gui_excl_mgr_flat_list -on  0
gui_covdetail_select -id  CovDetail.1   -name   Line
verdiWindowWorkMode -win $_vdCoverage_1 -coverageAnalysis
verdiSetActWin -dock widgetDock_Message
gui_open_cov  -hier simv.vdb -testdir {} -test {simv/test} -merge MergedTest -db_max_tests 10 -sdc_level 1 -fsm transition
verdiWindowResize -win $_vdCoverage_1 "510" "169" "1034" "710"
verdiWindowResize -win $_vdCoverage_1 "193" "169" "1351" "710"
verdiWindowResize -win $_vdCoverage_1 "153" "169" "1391" "710"
verdiWindowResize -win $_vdCoverage_1 "153" "169" "1755" "710"
verdiSetActWin -dock widgetDock_<Summary>
vdCovExit -noprompt
