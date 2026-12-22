/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06-SP3
// Date      : Mon Jun  8 16:05:35 2026
/////////////////////////////////////////////////////////////


module counter_DATA_WIDTH16_DW01_inc_0 ( A, SUM );
  input [15:0] A;
  output [15:0] SUM;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;

  gf180mcu_fd_sc_mcu7t5v0__addh_1 U2 ( .A(A[14]), .B(n2), .CO(n1), .S(SUM[14])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U3 ( .A(A[13]), .B(n3), .CO(n2), .S(SUM[13])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U4 ( .A(A[12]), .B(n4), .CO(n3), .S(SUM[12])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U5 ( .A(A[11]), .B(n5), .CO(n4), .S(SUM[11])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U6 ( .A(A[10]), .B(n6), .CO(n5), .S(SUM[10])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U7 ( .A(A[9]), .B(n7), .CO(n6), .S(SUM[9])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U8 ( .A(A[8]), .B(n8), .CO(n7), .S(SUM[8])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U9 ( .A(A[7]), .B(n9), .CO(n8), .S(SUM[7])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U10 ( .A(A[6]), .B(n10), .CO(n9), .S(SUM[6])
         );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U11 ( .A(A[5]), .B(n11), .CO(n10), .S(SUM[5]) );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U12 ( .A(A[4]), .B(n12), .CO(n11), .S(SUM[4]) );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U13 ( .A(A[3]), .B(n13), .CO(n12), .S(SUM[3]) );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U14 ( .A(A[2]), .B(n14), .CO(n13), .S(SUM[2]) );
  gf180mcu_fd_sc_mcu7t5v0__addh_1 U15 ( .A(A[1]), .B(A[0]), .CO(n14), .S(
        SUM[1]) );
  gf180mcu_fd_sc_mcu7t5v0__xor2_1 U19 ( .A1(n1), .A2(A[15]), .Z(SUM[15]) );
  gf180mcu_fd_sc_mcu7t5v0__inv_1 U20 ( .I(A[0]), .ZN(SUM[0]) );
endmodule


module counter_DATA_WIDTH16 ( clk, rst, q );
  output [15:0] q;
  input clk, rst;
  wire   N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15, N16
;

  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[0]  ( .D(N1), .CLK(clk), .RN(rst), 
        .Q(q[0]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[1]  ( .D(N2), .CLK(clk), .RN(rst), 
        .Q(q[1]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[2]  ( .D(N3), .CLK(clk), .RN(rst), 
        .Q(q[2]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[3]  ( .D(N4), .CLK(clk), .RN(rst), 
        .Q(q[3]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[4]  ( .D(N5), .CLK(clk), .RN(rst), 
        .Q(q[4]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[5]  ( .D(N6), .CLK(clk), .RN(rst), 
        .Q(q[5]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[6]  ( .D(N7), .CLK(clk), .RN(rst), 
        .Q(q[6]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[7]  ( .D(N8), .CLK(clk), .RN(rst), 
        .Q(q[7]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[8]  ( .D(N9), .CLK(clk), .RN(rst), 
        .Q(q[8]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[9]  ( .D(N10), .CLK(clk), .RN(rst), 
        .Q(q[9]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[10]  ( .D(N11), .CLK(clk), .RN(rst), 
        .Q(q[10]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[11]  ( .D(N12), .CLK(clk), .RN(rst), 
        .Q(q[11]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[12]  ( .D(N13), .CLK(clk), .RN(rst), 
        .Q(q[12]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[13]  ( .D(N14), .CLK(clk), .RN(rst), 
        .Q(q[13]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[14]  ( .D(N15), .CLK(clk), .RN(rst), 
        .Q(q[14]) );
  gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 \q_reg[15]  ( .D(N16), .CLK(clk), .RN(rst), 
        .Q(q[15]) );
  counter_DATA_WIDTH16_DW01_inc_0 add_x_1 ( .A(q), .SUM({N16, N15, N14, N13, 
        N12, N11, N10, N9, N8, N7, N6, N5, N4, N3, N2, N1}) );
endmodule

