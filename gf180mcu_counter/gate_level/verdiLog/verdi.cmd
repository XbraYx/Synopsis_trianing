simSetSimulator "-vcssv" -exec \
           "/home/temporal11/digitalDesign/gf180mcu_counter/gate_level/simv" \
           -args
debImport "-dbdir" \
          "/home/temporal11/digitalDesign/gf180mcu_counter/gate_level/simv.daidir"
debLoadSimResult \
           /home/temporal11/digitalDesign/gf180mcu_counter/gate_level/waveform.fsdb
wvCreateWindow
wvRestoreSignal -win $_nWave2 "counter.rc" -overWriteAutoAlias on -appendSignals \
           on
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "510" "169" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcHBDrag -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvRenameGroup -win $_nWave2 {G1} {DUT}
wvAddSignal -win $_nWave2 "/gls_counter_tb/DUT/clk" "/gls_counter_tb/DUT/rst" \
           "/gls_counter_tb/DUT/q\[15:0\]"
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvZoomOut -win $_nWave2
verdiSetActWin -win $_nWave2
wvZoomOut -win $_nWave2
wvZoom -win $_nWave2 348117.609354 643794.424991
verdiWindowResize -win $_Verdi_1 "762" "359" "900" "700"
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
verdiWindowResize -win $_Verdi_1 "434" "350" "900" "700"
debExit
