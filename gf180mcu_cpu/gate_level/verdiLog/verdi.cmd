simSetSimulator "-vcssv" -exec \
           "/home/temporal11/digitalDesign/gf180mcu_cpu/gate_level/simv" -args
debImport "-dbdir" \
          "/home/temporal11/digitalDesign/gf180mcu_cpu/gate_level/simv.daidir"
debLoadSimResult \
           /home/temporal11/digitalDesign/gf180mcu_cpu/gate_level/waveform.fsdb
wvCreateWindow
wvRestoreSignal -win $_nWave2 "cpu.rc" -overWriteAutoAlias on -appendSignals on
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "830" "169" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcHBDrag -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvAddSignal -win $_nWave2 "cpu_tb/DUT/clk"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/rst"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/din_1\[7:0\]"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/din_2\[7:0\]"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/din_3\[7:0\]"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/cmd_in\[6:0\]"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/dout_high\[7:0\]"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/dout_low\[7:0\]"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/cpu_rdy"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/zero"
wvAddSignal -win $_nWave2 "cpu_tb/DUT/error"
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvRenameGroup -win $_nWave2 {G1} {DUT}
srcHBSelect "cpu_tb.DUT" -win $_nTrace1
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave2
