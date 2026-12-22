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
gui_list_select -id CoverageTable.1 -list covtblInstancesList { prueba_tb   }
verdiSetActWin -dock widgetDock_<Summary>
gui_list_expand -id  CoverageTable.1   -list {covtblInstancesList} prueba_tb
gui_list_expand -id CoverageTable.1   prueba_tb
gui_list_action -id  CoverageTable.1 -list {covtblInstancesList} prueba_tb  -column {Toggle} 
verdiWindowResize -win $_vdCoverage_1 "510" "169" "1163" "710"
vdCovExit -noprompt
