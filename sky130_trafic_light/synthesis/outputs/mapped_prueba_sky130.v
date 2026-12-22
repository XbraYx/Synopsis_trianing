/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : X-2025.06-SP3
// Date      : Mon Jun  8 11:55:13 2026
/////////////////////////////////////////////////////////////


module prueba ( clk, rst, S1, S2 );
  output [2:0] S1;
  output [2:0] S2;
  input clk, rst;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15,
         N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29,
         N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43,
         N44, N45, N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57,
         N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69, N70, N71,
         N72, N73, N74, N75, N76, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, net23, net24, net25, net26;
  wire   [1:0] state;
  wire   [3:0] time_counter;

  GTECH_AND2 C11 ( .A(N10), .B(N11), .Z(N12) );
  GTECH_OR2 C13 ( .A(state[1]), .B(N11), .Z(N13) );
  GTECH_OR2 C16 ( .A(N10), .B(state[0]), .Z(N15) );
  GTECH_OR2 C20 ( .A(N10), .B(N11), .Z(N17) );
  LT_UNS_OP lt_25 ( .A(time_counter), .B({1'b1, 1'b0, 1'b1}), .Z(N20) );
  LT_UNS_OP lt_29 ( .A(time_counter), .B({1'b1, 1'b1, 1'b0}), .Z(N21) );
  LT_UNS_OP lt_40 ( .A(time_counter), .B({1'b1, 1'b0, 1'b1}), .Z(N41) );
  LT_UNS_OP lt_44 ( .A(time_counter), .B({1'b1, 1'b1, 1'b0}), .Z(N42) );
  \**SEQGEN**  \S2_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(N85), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(S2[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N79) );
  \**SEQGEN**  \S2_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(N84), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(S2[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N79) );
  \**SEQGEN**  \S2_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N83), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(S2[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N79) );
  \**SEQGEN**  \time_counter_reg[3]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N76), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        time_counter[3]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \time_counter_reg[2]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N75), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        time_counter[2]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \time_counter_reg[1]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N74), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        time_counter[1]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \time_counter_reg[0]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N73), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        time_counter[0]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \state_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N77) );
  \**SEQGEN**  \state_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N78), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N77) );
  \**SEQGEN**  \S1_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(N82), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(S1[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N79) );
  \**SEQGEN**  \S1_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(N81), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(S1[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N79) );
  \**SEQGEN**  \S1_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N80), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(S1[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N79) );
  ADD_UNS_OP add_28 ( .A(time_counter), .B(1'b1), .Z({N27, N26, N25, N24}) );
  ADD_UNS_OP add_43 ( .A(time_counter), .B(1'b1), .Z({N48, N47, N46, N45}) );
  ADD_UNS_OP add_32 ( .A(time_counter), .B(1'b1), .Z({N32, N31, N30, N29}) );
  ADD_UNS_OP add_47 ( .A(time_counter), .B(1'b1), .Z({N53, N52, N51, N50}) );
  SELECT_OP C146 ( .DATA1(1'b1), .DATA2(1'b1), .DATA3(1'b0), .CONTROL1(N0), 
        .CONTROL2(N34), .CONTROL3(N23), .Z(N33) );
  GTECH_BUF B_0 ( .A(N20), .Z(N0) );
  SELECT_OP C147 ( .DATA1({N27, N26, N25, N24}), .DATA2({N32, N31, N30, N29}), 
        .DATA3({1'b0, 1'b0, 1'b0, 1'b0}), .CONTROL1(N0), .CONTROL2(N34), 
        .CONTROL3(N23), .Z({N38, N37, N36, N35}) );
  SELECT_OP C148 ( .DATA1(1'b0), .DATA2(1'b0), .DATA3(1'b1), .CONTROL1(N0), 
        .CONTROL2(N34), .CONTROL3(N23), .Z(N39) );
  SELECT_OP C149 ( .DATA1(1'b1), .DATA2(1'b1), .DATA3(1'b0), .CONTROL1(N1), 
        .CONTROL2(N55), .CONTROL3(N44), .Z(N54) );
  GTECH_BUF B_1 ( .A(N41), .Z(N1) );
  SELECT_OP C150 ( .DATA1({N48, N47, N46, N45}), .DATA2({N53, N52, N51, N50}), 
        .DATA3({1'b0, 1'b0, 1'b0, 1'b0}), .CONTROL1(N1), .CONTROL2(N55), 
        .CONTROL3(N44), .Z({N59, N58, N57, N56}) );
  SELECT_OP C151 ( .DATA1(1'b0), .DATA2(1'b0), .DATA3(1'b1), .CONTROL1(N1), 
        .CONTROL2(N55), .CONTROL3(N44), .Z(N60) );
  SELECT_OP C152 ( .DATA1(N39), .DATA2(N60), .DATA3(1'b0), .DATA4(1'b0), 
        .CONTROL1(N2), .CONTROL2(N3), .CONTROL3(N4), .CONTROL4(N5), .Z(N61) );
  GTECH_BUF B_2 ( .A(N12), .Z(N2) );
  GTECH_BUF B_3 ( .A(N14), .Z(N3) );
  GTECH_BUF B_4 ( .A(N16), .Z(N4) );
  GTECH_BUF B_5 ( .A(N18), .Z(N5) );
  SELECT_OP C153 ( .DATA1(N33), .DATA2(N54), .DATA3(1'b0), .DATA4(1'b0), 
        .CONTROL1(N2), .CONTROL2(N3), .CONTROL3(N4), .CONTROL4(N5), .Z(N62) );
  SELECT_OP C154 ( .DATA1({N34, N20}), .DATA2({1'b0, 1'b0}), .CONTROL1(N2), 
        .CONTROL2(N3), .Z({N64, N63}) );
  SELECT_OP C155 ( .DATA1({1'b0, 1'b0}), .DATA2({N55, N41}), .CONTROL1(N2), 
        .CONTROL2(N3), .Z({N66, N65}) );
  SELECT_OP C156 ( .DATA1(1'b1), .DATA2(1'b1), .DATA3(1'b0), .DATA4(1'b0), 
        .CONTROL1(N2), .CONTROL2(N3), .CONTROL3(N4), .CONTROL4(N5), .Z(N67) );
  SELECT_OP C157 ( .DATA1({N38, N37, N36, N35}), .DATA2({N59, N58, N57, N56}), 
        .CONTROL1(N2), .CONTROL2(N3), .Z({N71, N70, N69, N68}) );
  SELECT_OP C158 ( .DATA1(1'b1), .DATA2(N67), .CONTROL1(N6), .CONTROL2(N7), 
        .Z(N72) );
  GTECH_BUF B_6 ( .A(rst), .Z(N6) );
  GTECH_BUF B_7 ( .A(N8), .Z(N7) );
  SELECT_OP C159 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N71, N70, N69, 
        N68}), .CONTROL1(N6), .CONTROL2(N7), .Z({N76, N75, N74, N73}) );
  SELECT_OP C160 ( .DATA1(1'b1), .DATA2(N61), .CONTROL1(N6), .CONTROL2(N7), 
        .Z(N77) );
  SELECT_OP C161 ( .DATA1(1'b0), .DATA2(N12), .CONTROL1(N6), .CONTROL2(N7), 
        .Z(N78) );
  SELECT_OP C162 ( .DATA1(1'b1), .DATA2(N62), .CONTROL1(N6), .CONTROL2(N7), 
        .Z(N79) );
  SELECT_OP C163 ( .DATA1({1'b0, 1'b1, 1'b0}), .DATA2({N64, N63, N14}), 
        .CONTROL1(N6), .CONTROL2(N7), .Z({N82, N81, N80}) );
  SELECT_OP C164 ( .DATA1({1'b0, 1'b0, 1'b1}), .DATA2({N66, N65, N12}), 
        .CONTROL1(N6), .CONTROL2(N7), .Z({N85, N84, N83}) );
  GTECH_NOT I_0 ( .A(rst), .Z(N8) );
  GTECH_BUF B_8 ( .A(N8), .Z(N9) );
  GTECH_NOT I_1 ( .A(state[1]), .Z(N10) );
  GTECH_NOT I_2 ( .A(state[0]), .Z(N11) );
  GTECH_NOT I_3 ( .A(N13), .Z(N14) );
  GTECH_NOT I_4 ( .A(N15), .Z(N16) );
  GTECH_NOT I_5 ( .A(N17), .Z(N18) );
  GTECH_AND2 C184 ( .A(N9), .B(N12), .Z(N19) );
  GTECH_OR2 C187 ( .A(N21), .B(N20), .Z(N22) );
  GTECH_NOT I_6 ( .A(N22), .Z(N23) );
  GTECH_AND2 C189 ( .A(N19), .B(N20), .Z(net23) );
  GTECH_AND2 C190 ( .A(N19), .B(N34), .Z(N28) );
  GTECH_AND2 C191 ( .A(N9), .B(N14), .Z(N40) );
  GTECH_OR2 C194 ( .A(N42), .B(N41), .Z(N43) );
  GTECH_NOT I_7 ( .A(N43), .Z(N44) );
  GTECH_AND2 C196 ( .A(N40), .B(N41), .Z(net25) );
  GTECH_AND2 C197 ( .A(N40), .B(N55), .Z(N49) );
  GTECH_NOT I_8 ( .A(N20), .Z(N86) );
  GTECH_AND2 C199 ( .A(N21), .B(N86), .Z(N34) );
  GTECH_AND2 C200 ( .A(N28), .B(N86), .Z(net24) );
  GTECH_NOT I_9 ( .A(N41), .Z(N87) );
  GTECH_AND2 C202 ( .A(N42), .B(N87), .Z(N55) );
  GTECH_AND2 C203 ( .A(N49), .B(N87), .Z(net26) );
endmodule

