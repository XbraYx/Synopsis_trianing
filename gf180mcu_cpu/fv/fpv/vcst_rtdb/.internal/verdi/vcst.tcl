## VerdiPlay
source ./verdi_vcst.tcl
verdiDockWidgetSetCurTab -dock windowDock_vcstConsole_2
::vcst::setPrimaryWindows 1fc12fe0
::vcst::setPrimaryWindows 20d5a4f0
::vcst::createAnalyzerAction
::vcst::creatResetLayoutAction
::vcst::setPrimaryWindows 1fc12fe0
::vcst::creatAssertAnalyzerAction
set ::vcst::EnableUDWin 1
qwConfig -type nWave -cmds [list {qwAddToolBarGroup -group "UDWinGroup"} {qwAddToolBarGroup -group "AssertAnalyzer"}]
srcSetOptions -lockActView on
::vcst::createAddTraceToWaveAction
source /opt/Synopsys/vc_formal/X-2025.06-SP1-1/auxx/monet/tcl/menu.tcl

verdiWindowPrependTitle -win $_nTrace1 -preTitle {}
vcstVerdiRegisterColors -colors #a0a0a4,#c0c0c0,#000000,#ff0000,#ffff00,#0000ff,#008000,#ffffff,#b5e61d,#ffaec9,#efe4b0,#00cd00,#ff9307,#ff4343,#000000,#646464,#00007f,#660099,#c4c400,#ff7f27,#666600,#000000,#880000,#bf6f00,#008000,#4a766e,#0000ff,#000080,#000000,#00819b,#aaaaaa,#c0c0c0,#e3f4ff,#ff0000,#808080,#000000,#000000,#ffff01,#01ff01,#ff0101,#ff9307,#01ffff,#f700ff,#999999,#ff80ff,#000000,#a8ffa8,#ce8902,#52d017,#f62817,#e6bf83,#b86500,#ff7722,#ffef00,#9afeff,#d891ef,#808080,#c7c7c7,#d6f0d6,#f1f0c8,#dbcaf0,#800000,#ffa500,#c4c4c4,#ebebeb,#be0000,#00be00,#bebe00,#0000be,#be00be,#00bebe,#bebebe
verdiAboutDlg -banner {
VC Static

Version X-2025.06-SP1-1 for linux64 - Oct 16, 2025

Copyright (c) 2010 - 2025 Synopsys, Inc.
}
set ::vcst::_top "cpu"
set ::vcst::_elab ""
set ::vcst::_elabOpts {}
set ::vcst::_rtdbDir {/home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb}
set ::vcst::_hiddenDir {.internal}
set ::vcst::_masterMode false
set ::vcst::_workLib ""
set ::vcst::_upfOpts " -upf "
set ::vcst::_enableKdb "true"
set ::vcst::_simBinPath "cpu.exe"
set ::vcst::_goldenUpfConfig {}
set ::vcst::_nldmNschema {false}
set ::vcst::_kdbAlias {true}
set ::vcst::_covDut {}
set ::vcst::_splitbus {false}
set ::vcst::_enableVerdiLog {1}
set ::vcst::_fml_max_proof_depth {}
set ::vcst::_smartLoad {true}
set ::vcst::_compositeTrace {1}
set ::vcst::_strategyFilePath {}
set ::vcst::_enableVnrWriteKdb {false}
set ::vcst::_bIsFormalFlow {true}
set ::vcst::_bGlobalFsdbPresent {false}
set ::vcst::_sRunModes {}
set ::vcst::_enableVnrWriteKdbResolve {true}
set ::vcst::_disableSymbolLibraryImportMessage {false}
set ::vcst::_enableKdbRemoval {false}
set ::vcst::_diucFlow {false}
set ::vcst::_libArgs ""
set ::vcst::_seqXmlFile ""
schSetVCSTDelimiter -VHDLGenDelim "."
schUnifiedNetList -skipKdb
schSetPreference -turboLibs {} -turboLibPaths {}
verdiSetPrefEnv -bSpecifyWindowTitleForDockContainer off
paSetPreference -brightenPowerColor on
schSetPreference -showPassThroughNet on
paSetPreference -AnnotateSignal off
paSetPreference -highlightPowerObject off
srcAssertSetOpt -addSigToWave 0 -addSigWithExpGrp 1 -maskWave 0 -ShowCycleInfo 1
srcBlockFilelocateDlg on
verdiRunVcst -on
schSetVCSTDelimiter -hierDelim .
set ::vcst::_vcstAppHierDelim "."
srcSetXpropOption "tmerge"
set ::vcst::_powerDbDir ""
set ::vcst::_bRestore ""
::vcst::loadMainWin "1"
srcBlockFilelocateDlg off

setStyleFvProgress -css {font-family:Bitstream Vera Sans monospace;font-size:11px}
setStyleFvGoalProgress -css {font-family:Bitstream Vera Sans monospace;font-size:11px}
verdiSetFont -font "Bitstream Vera Sans" -size "11"
verdiSetPrefEnv -monoFontSize "11"
verdiVcstCheckFv -taskName 

verdiVcstEnableAppMode -enable FRV

schResetDisplayAttr -white

verdiRunVcstCmd "___fvWaitAnnotation
" -no_wait
verdiRunVcstCmd "___fvSetReuseWave
" -no_wait
srcSetPreference -tabNum 16
verdiSetStatusMsg -win Verdi_1 -color black { Design import ready }
verdiGetVcstCmdResult -xmlstr {<Command name="___fvWaitAnnotation
" received="1"></Command>}

verdiGetVcstCmdResult -xmlstr {<Command name="___fvSetReuseWave
" received="1"></Command>}

verdiSetPrefEnv -bDockNewWindowInContainerWhenFindSameType "off"
set ::vcst::_bRestore ""
verdiLayoutFreeze -off
verdiDockWidgetHide -dock windowDock_vcstConsole_2
verdiToolBar -rm toolbarFusaExclMenu
verdiToolBar -rm toolbarHB_TOGGLE_PANEL toolbarHB_EMULATION_PANEL toolbarHB_PRODTYPE_PANEL UVM_AWARE_DEBUG AMS_CONFIG_TOOLBAR NOVAS_TBBR_INTERACTIVEVIEW_PANEL NOVAS_TBBR_DEBUG_REWIND_COMMAND NOVAS_TBBR_DEBUG_REWIND_UNDO_REDO_COMMAND NOVAS_TBBR_DEBUG_REVERSE_COMMAND NOVAS_TBBR_DEBUG_VSIM_COMMAND NOVAS_EMULATION_DEBUG_COMMAND CVG_CER_PANEL NOVAS_TBBR_DEBUG_COMMAND
llmSetRestartCB -enable 1 -check 0
verdiVcstOnPropSelectionChanged -strNum 0 -propList {}
receiveFvProgress /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/verdi/gridUsage.xml0
syncSignoffCovParamFromRcFile
verdiGetVcstCmdResult -xmlstr {<Command name="___fvSyncSignoffCovParam" received="1"></Command>}

verdiEmbedApp -winId 56623119 -label VCF:GoalList -type VcstActivityView -noCloseBtn
verdiEmbedApp -winId 56623117 -label VCF:TaskList -type vcstActivityTree -noCloseBtn
verdiDockWidgetMove -dock widgetDock_VCF:TaskList -dock widgetDock_<Inst._Tree>
verdiDockWidgetSetCurTab -dock widgetDock_VCF:GoalList
verdiVcstEnableGenFV -enable true
verdiDockWidgetSetCurTab -dock widgetDock_VCF:TaskList
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
verdiVcstSetAppmode -mode FPV -fromVcst
verdiSetRCValue -section appSetting -key monoFont -value {DejaVu Sans Mono(12)};
verdiVcstOrcUpdateOrchestration -effortList
catch {verdiVcstOnFmlVarChanged -key {fml_effort} -value {}}
verdiVcstSyncMsgColor -errorColor "default_red" -warningColor "default_none" -infoColor "default_none"
srcSetBlackbox   -delim {.}
srcSetGlassbox  -delim {.}
verdiSetRCValue -section appSetting -key font -value {Bitstream Vera Sans(11)};
vcstRunCovCmd -async {gui_adjust_view_size -size 11}
srcSetSnipSignal -reset
report_fv_complexity -silent
vcstPropertyDensityShow -silent abstraction
verdiGetRCValue -section appSetting -key reuseWave 
verdiVcstResizeTopWin
verdiSetRCValue -section appSetting -key fvSize -value {PROPERTY_ELAPSED_TIME,100:PROPERTY_ENGINE,65:PROPERTY_NAME,200:PROPERTY_STATUS,75:PROPERTY_TYPE,65:PROPERTY_VACUITY,75:PROPERTY_WITNESS,75:};
vcstSetPrefEnv -infoColor "black"
verdiSetRCValue -section appSetting -key fvSize -value {PROPERTY_ELAPSED_TIME,250:PROPERTY_ENGINE,65:PROPERTY_NAME,200:PROPERTY_STATUS,75:PROPERTY_TYPE,65:PROPERTY_VACUITY,75:PROPERTY_WITNESS,75:};
verdiVcstCheckFv -taskName FPV
receiveFvProgress /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/verdi/gridUsage.xml1
