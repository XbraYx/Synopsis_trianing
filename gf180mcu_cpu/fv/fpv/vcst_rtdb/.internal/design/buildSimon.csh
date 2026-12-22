#!/bin/csh -f
setenv VCS_HOME /opt/Synopsys/vc_formal/X-2025.06-SP1-1/vcs-mx
setenv VC_STATIC_HOME /opt/Synopsys/vc_formal/X-2025.06-SP1-1
setenv SYNOPSYS_SIM_SETUP /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/synopsys_sim.setup

$VCS_HOME/bin/vlogan  -kdb=common_elab /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/undef_vcs.v -Xvd_opts=-silent,+disable_message+C00373,-ssy,-ssv,-ssz -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/analyzeCmd1 -kdb=incopt  -Xufe=parallel:incrdump  -full64  -libfile_opt 

$VCS_HOME/bin/vlogan  -kdb=common_elab /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/undef_vcs.v -Xvd_opts=-silent,+disable_message+C00373,-ssy,-ssv,-ssz -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/analyzeCmd2 -kdb=incopt  -Xufe=parallel:incrdump  -full64  -libfile_opt 

$VCS_HOME/bin/vlogan  -kdb=common_elab /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/undef_vcs.v -Xvd_opts=-silent,+disable_message+C00373,-ssy,-ssv,-ssz -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/analyzeCmd3 -kdb=incopt  -Xufe=parallel:incrdump  -full64  -libfile_opt 

$VCS_HOME/bin/vlogan  -kdb=common_elab /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/undef_vcs.v -Xvd_opts=-silent,+disable_message+C00373,-ssy,-ssv,-ssz -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/analyzeCmd4 -kdb=incopt  -Xufe=parallel:incrdump  -full64  -libfile_opt 

$VCS_HOME/bin/vlogan  -kdb=common_elab /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/undef_vcs.v -Xvd_opts=-silent,+disable_message+C00373,-ssy,-ssv,-ssz -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/analyzeCmd5 -kdb=incopt  -Xufe=parallel:incrdump  -full64  -libfile_opt 

$VCS_HOME/bin/vlogan  -kdb=common_elab /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/undef_vcs.v -Xvd_opts=-silent,+disable_message+C00373,-ssy,-ssv,-ssz -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/analyzeCmd6 -kdb=incopt  -Xufe=parallel:incrdump  -full64  -libfile_opt 

$VCS_HOME/bin/vcs -file /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/.internal/design/elaborateCmd -Xvcstatic_extns=0x4  -Xvcstatic_extns=0x1000  -Xvcstatic_extns=0x100  +warn=noSM_CCE  -units  -error=IRRIPS  -kdb=common_elab  -Xufe=parallel:incrdump  -kdb=incopt  +warn=noKDB-ELAB-E  -Xverdi_elab_opts=-saveLevel  -verdi_opts "-logdir /home/temporal11/digitalDesign/gf180mcu_cpu/fv/fpv/vcst_rtdb/verdi/elabcomLog " -Xvd_opts=,-ssy,-ssv,-ssz,-silent,+disable_message+C00373, -full64 
