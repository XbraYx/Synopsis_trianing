verdiSetActWin -dock widgetDock_<Decl._Tree>
verdiWindowWorkMode -win $_Verdi_1 -formalVerification
verdiDockWidgetDisplay -dock windowDock_vcstConsole_2
srcSetPreference -vcstOpts \
           {-demo -file scripts/fpv_script.tcl -fml_license_access TIERED_ONLY -prompt vcf -fmode _default -new_verdi_comm}
verdiWindowResize -win $_Verdi_1 "50" "0" "1250" "800"
verdiSetActWin -dock widgetDock_VCF:GoalList
verdiWindowResize -win $_Verdi_1 "50" "32" "1250" "800"
verdiWindowResize -win $_Verdi_1 "50" "32" "1252" "802"
schSetVCSTDelimiter -VHDLGenDelim "."
schUnifiedNetList -skipKdb
schSetPreference -moduleFontColor ID_CYAN2 -instFontColor ID_CYAN2 -portFontColor \
           ID_CYAN2 -instPortFontColor ID_CYAN2 -netFontColor ID_CYAN2
verdiSetPrefEnv -bSpecifyWindowTitleForDockContainer "off"
paSetPreference -brightenPowerColor on
paSetPreference -AnnotateSignal off -brightenPowerColor on
paSetPreference -AnnotateSignal off -highlightPowerObject off -brightenPowerColor \
           on
schSetVCSTDelimiter -hierDelim "."
srcSetXpropOption "tmerge"
wvSetPreference -overwrite off
wvSetPreference -getAllSignal off
simSetSimulator "-vcssv" -exec \
           "/home/temporal11/digitalDesign/sky130_traffic_light_2/fv/fpv/vcst_rtdb/.internal/design/prueba.exe" \
           -args
debImport "-simflow" "-smart_load_kdb" "-dbdir" \
          "/home/temporal11/digitalDesign/sky130_traffic_light_2/fv/fpv/vcst_rtdb/.internal/design/prueba.exe.daidir" \
          -autoalias
schResetDisplayAttr -white
srcSetPreference -tabNum 16
srcSetSnipSignal -reset
verdiSetActWin -win $_vcstConsole_2
debExit
