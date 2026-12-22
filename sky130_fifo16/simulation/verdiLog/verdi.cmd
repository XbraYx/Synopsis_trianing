simSetSimulator "-vcssv" -exec \
           "/home/temporal11/digitalDesign/sky130_fifo16/simulation/simv" \
           -args
debImport "-dbdir" \
          "/home/temporal11/digitalDesign/sky130_fifo16/simulation/simv.daidir"
debLoadSimResult \
           /home/temporal11/digitalDesign/sky130_fifo16/simulation/waveform.fsdb
wvCreateWindow
wvRestoreSignal -win $_nWave2 "fifo16.rc" -overWriteAutoAlias on -appendSignals \
           on
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "510" "169" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBDrag -win $_nTrace1
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvRenameGroup -win $_nWave2 {G1} {DUT}
wvAddSignal -win $_nWave2 "/fifo16_tb/DUT/clk" "/fifo16_tb/DUT/rst" \
           "/fifo16_tb/DUT/rd_en" "/fifo16_tb/DUT/wr_en" \
           "/fifo16_tb/DUT/data_i\[31:0\]" "/fifo16_tb/DUT/data_o\[31:0\]" \
           "/fifo16_tb/DUT/empty" "/fifo16_tb/DUT/full"
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("start" 0)}
wvRenameGroup -win $_nWave2 {G2} {start}
wvSetCursor -win $_nWave2 14416.597510 -snap {("DUT" 8)}
verdiSetActWin -win $_nWave2
wvSelectSignal -win $_nWave2 {( "DUT" 8 )} 
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
debExit
