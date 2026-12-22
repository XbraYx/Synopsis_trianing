## VerdiPlay
source ./verdi_vcst.tcl
verdiVcstSetSviPid -pid 836157
verdiVcstResizeTopWin
verdiVcstGetVerdiFont; verdiVcfEnableSetting
verdiDockWidgetSetCurTab -dock windowDock_vcstConsole_2
::vcst::createAnalyzerAction
::vcst::creatResetLayoutAction
::vcst::creatAssertAnalyzerAction
set ::vcst::EnableUDWin 1
qwConfig -type nWave -cmds [list {qwAddToolBarGroup -group "UDWinGroup"} {qwAddToolBarGroup -group "AssertAnalyzer"}]
srcSetOptions -lockActView on
::vcst::createAddTraceToWaveAction
source /opt/Synopsys/vc_formal/X-2025.06-SP1-1/auxx/monet/tcl/menu.tcl

verdiWindowPrependTitle -win $_nTrace1 -preTitle {}
vcstVerdiRegisterColors -colors #a0a0a4,#c0c0c0,#000000,#ff0000,#ffff00,#0000ff,#008000,#ffffff,#b5e61d,#ffaec9,#efe4b0,#00cd00,#ff9307,#ff4343,#000000,#646464,#00007f,#660099,#c4c400,#ff7f27,#666600,#000000,#880000,#bf6f00,#008000,#4a766e,#0000ff,#000080,#000000,#00819b,#aaaaaa,#c0c0c0,#e3f4ff,#ff0000,#808080,#000000,#000000,#ffff01,#01ff01,#ff0101,#ff9307,#01ffff,#f700ff,#999999,#ff80ff,#000000,#a8ffa8,#ce8902,#52d017,#f62817,#e6bf83,#b86500,#ff7722,#ffef00,#9afeff,#d891ef,#808080,#c7c7c7,#d6f0d6,#f1f0c8,#dbcaf0,#800000,#ffa500,#c4c4c4,#ebebeb,#be0000,#00be00,#bebe00,#0000be,#be00be,#00bebe,#bebebe
verdiSetStatusMsg -win Verdi_1 {Running: (2026-06-07 00:07:10)   3.55s (Session active)}
set ::vcst::_compositeTrace {1}
verdiVcstSyncMsgColor -errorColor "default_red" -warningColor "default_none" -infoColor "default_none"
verdiVcstOnPropSelectionChanged -strNum 0 -propList {}
verdiDockWidgetSetCurTab -dock widgetDock_VCF:GoalList
llmRaiseGenFv
verdiVcstEnableGenFV -enable true
verdiVcstDesignLoaded
verdiVcstDesignLoaded
verdiDockWidgetSetCurTab -dock widgetDock_VCF:TaskList
verdiVcstSetAppmode -mode FPV -fromVcst
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
verdiAboutDlg -banner {
VC Static

Version X-2025.06-SP1-1 for linux64 - Oct 16, 2025

Copyright (c) 2010 - 2025 Synopsys, Inc.
}
verdiSetStatusMsg -win Verdi_1 -color red { Design import... cross probing not ready }
set ::vcst::_top "prueba"
set ::vcst::_elab ""
set ::vcst::_elabOpts {}
set ::vcst::_rtdbDir {/home/temporal11/digitalDesign/sky130_prueba/fv/fpv/vcst_rtdb}
set ::vcst::_hiddenDir {.internal}
set ::vcst::_masterMode true
set ::vcst::_workLib ""
set ::vcst::_upfOpts " -upf "
set ::vcst::_enableKdb "true"
set ::vcst::_simBinPath "prueba.exe"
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
verdiDockWidgetFix -dock widgetDock_VCF:GoalList
::vcst::loadMainWin "0"
verdiDockWidgetUnfix -dock widgetDock_VCF:GoalList

srcBlockFilelocateDlg off

setStyleFvProgress -css {font-family:DejaVu Sans monospace;font-size:12px}
setStyleFvGoalProgress -css {font-family:DejaVu Sans monospace;font-size:12px}
verdiSetFont -font "DejaVu Sans" -size "12"
verdiSetPrefEnv -monoFontSize "12"
verdiVcstEnableAppMode -enable FRV

schResetDisplayAttr -white

verdiRunVcstCmd "___fvWaitAnnotation
" -no_wait
verdiRunVcstCmd "___fvSetReuseWave
" -no_wait
verdiSetStatusMsg -win Verdi_1 -color black { Design import ready }
verdiGetVcstCmdResult -xmlstr {<Command name="___fvWaitAnnotation
" received="1"></Command>}

verdiGetVcstCmdResult -xmlstr {<Command name="___fvSetReuseWave
" received="1"></Command>}

srcSetPreference -tabNum 16
verdiSetPrefEnv -bDockNewWindowInContainerWhenFindSameType "off"
set ::vcst::_bRestore ""
verdiLayoutFreeze -off
verdiToolBar -rm toolbarFusaExclMenu
verdiToolBar -rm toolbarHB_TOGGLE_PANEL toolbarHB_EMULATION_PANEL toolbarHB_PRODTYPE_PANEL UVM_AWARE_DEBUG AMS_CONFIG_TOOLBAR NOVAS_TBBR_INTERACTIVEVIEW_PANEL NOVAS_TBBR_DEBUG_REWIND_COMMAND NOVAS_TBBR_DEBUG_REWIND_UNDO_REDO_COMMAND NOVAS_TBBR_DEBUG_REVERSE_COMMAND NOVAS_TBBR_DEBUG_VSIM_COMMAND NOVAS_EMULATION_DEBUG_COMMAND CVG_CER_PANEL NOVAS_TBBR_DEBUG_COMMAND
verdiRunVcstCmd "action aaVerdiRestoreClipboard -trigger
" -no_wait
verdiGetVcstCmdResult -xmlstr {<Command name="action" received="1"></Command>}

verdiGetVcstCmdResult -xmlstr {<Command name="action" status="1"></Command>}

llmSetRestartCB -enable 1 -check 0
syncSignoffCovParamFromRcFile
verdiGetVcstCmdResult -xmlstr {<Command name="___fvSyncSignoffCovParam" received="1"></Command>}

verdiVcstDesignLoaded
verdiVcstCheckFv -taskName FPV
vcstRunCovCmd -async gui_vcst_set_parameters -is_running true
set ::vcst::_fml_max_proof_depth {-1};set ::vcst::_fml_max_time {12H};catch {verdiVcstOnFmlVarChanged -key {fml_effort} -value {default}}
verdiGetVcstCmdResult -xmlstr {<Command name="check_fv" status="1" />}
viaLogViewerLoadVcstConsoleLogRc; set vcstMasterSourceDone 1
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
schSetPreference -displayAbstractSrc off 
srcSetBlackbox   -delim {.}
srcSetGlassbox  -delim {.}
verdiVcstOrcUpdateOrchestration -effortList default,high,bug_hunting,discovery,userorc
verdiVcstChangeGoalListTabName -tabName VCF:GoalList
verdiVcstChangeGoalListTabName -tabName VCF:GoalList(FPV)
srcSetSnipSignal -reset
report_fv_complexity -silent
vcstPropertyDensityShow -silent abstraction
verdiGetRCValue -section appSetting -key reuseWave 
receiveFvProgress /home/temporal11/digitalDesign/sky130_prueba/fv/fpv/vcst_rtdb/.internal/verdi/gridUsage.xml0
verdiSetRCValue -section appSetting -key conSize -value {PROPERTY_CLASS,100:PROPERTY_EXPRESSION,100:PROPERTY_NAME,408:PROPERTY_TYPE,100:PROPERTY_VACUITY,100:PROPERTY_WITNESS,100:};
verdiVcstCheckFv -taskName FPV
verdiSetStatusMsg -win Verdi_1 {[Filter Updated] Properties: 15; Passed: 13; Failed: 2; Others: 0}
verdiSetStatusMsg -win Verdi_1 "\[Filter Updated\] Properties: 15"
verdiSetRCValue -section appSetting -key fvSize -value {PROPERTY_ELAPSED_TIME,117:PROPERTY_ENGINE,65:PROPERTY_NAME,453:PROPERTY_STATUS,75:PROPERTY_TYPE,65:PROPERTY_VACUITY,75:PROPERTY_WITNESS,75:};
verdiVcstOnPropSelectionChanged -strNum 1 -propList {prueba.fv_prueba_inst.cov_fpv_cover_reset_low}
verdiLayoutFreeze -off
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcShowDefine -incrSearch {prueba.fv_prueba_inst.cov_fpv_cover_reset_low}; 
verdiVcstOnPropSelectionChanged -strNum 1 -propList {prueba.fv_prueba_inst.cov_fpv_cover_reset_low}
