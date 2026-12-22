simSetSimulator "-vcssv" -exec "./simv" -args " " -uvmDebug on
debImport "-i" "-simflow" "-dbdir" "./simv.daidir"
srcTBInvokeSim
verdiSetActWin -dock widgetDock_<Member>
verdiWindowResize -win $_Verdi_1 "510" "169" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvCreateWindow
verdiSetActWin -win $_nWave3
srcHBDrag -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvDumpScope "fifo16_tb.DUT"
wvSetPosition -win $_nWave3 {("DUT" 0)}
wvRenameGroup -win $_nWave3 {G1} {DUT}
wvAddSignal -win $_nWave3 "/fifo16_tb/DUT/clk" "/fifo16_tb/DUT/rst" \
           "/fifo16_tb/DUT/rd_en" "/fifo16_tb/DUT/wr_en" \
           "/fifo16_tb/DUT/data_i\[31:0\]" "/fifo16_tb/DUT/data_o\[31:0\]" \
           "/fifo16_tb/DUT/empty" "/fifo16_tb/DUT/full"
wvSetPosition -win $_nWave3 {("DUT" 0)}
wvSetPosition -win $_nWave3 {("DUT" 8)}
wvSetPosition -win $_nWave3 {("DUT" 8)}
srcTBRunSim
wvSetCursor -win $_nWave3 1029472.060164 -snap {("G2" 0)}
verdiSetActWin -win $_nWave3
debExit
