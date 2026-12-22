module top(
  input clk_pad,
  input rst_n_pad,
  input [3:0]d_in_pad,
	input load_pad,
	input en_pad,
	output [3:0]count_pad	
);

//-------Variables-------//
logic clk, rst_n, en, load;
logic [3:0] d_in, count;

counter cont1(.*);

gf180mcu_fd_io__dvdd pg_cell_1();
gf180mcu_fd_io__dvss pg_cell_2();
gf180mcu_fd_io__dvdd pg_cell_3();
gf180mcu_fd_io__dvss pg_cell_4();
gf180mcu_fd_io__dvdd pg_cell_5();
gf180mcu_fd_io__dvss pg_cell_6();
gf180mcu_fd_io__dvdd pg_cell_7();
gf180mcu_fd_io__dvss pg_cell_8();

//---------------inputs
gf180mcu_fd_io__in_c clk_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(clk_pad), .Y(clk),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);
gf180mcu_fd_io__in_c rst_n_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(rst_n_pad), .Y(rst_n),
  .DVDD(), .DVSS(), .VDD(), .VSS()
); 
gf180mcu_fd_io__in_c load_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(load_pad), .Y(load),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);
gf180mcu_fd_io__in_c en_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(en_pad), .Y(en),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);

gf180mcu_fd_io__in_c d_in0_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(d_in_pad[0]), .Y(d_in[0]),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);
gf180mcu_fd_io__in_c d_in1_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(d_in_pad[1]), .Y(d_in[1]),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);
gf180mcu_fd_io__in_c d_in2_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(d_in_pad[2]), .Y(d_in[2]),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);
gf180mcu_fd_io__in_c d_in3_cell(
  .PU(1'b0), .PD(1'b0),
  .PAD(d_in_pad[3]), .Y(d_in[3]),
  .DVDD(), .DVSS(), .VDD(), .VSS()
);


//-----------------outputs
gf180mcu_fd_io__bi_t count0_cell(
      .CS(1'b0),
	    .SL(1'b0),
	    .IE(1'b0),
	    .OE(1'b1),
	    .PU(1'b0),
	    .PD(1'b0),
	    .A(count[0]),
	    .PDRV0(1'b0),
	    .PDRV1(1'b0),
	    .PAD(count_pad[0]),
	    .Y(),
	    .DVDD(),
	    .DVSS(),
	    .VDD(),
	    .VSS()
    );

gf180mcu_fd_io__bi_t count1_cell(
      .CS(1'b0),
	    .SL(1'b0),
	    .IE(1'b0),
	    .OE(1'b1),
	    .PU(1'b0),
	    .PD(1'b0),
	    .A(count[1]),
	    .PDRV0(1'b0),
	    .PDRV1(1'b0),
	    .PAD(count_pad[1]),
	    .Y(),
	    .DVDD(),
	    .DVSS(),
	    .VDD(),
	    .VSS()
    );
	
gf180mcu_fd_io__bi_t count2_cell(
      .CS(1'b0),
	    .SL(1'b0),
	    .IE(1'b0),
	    .OE(1'b1),
	    .PU(1'b0),
	    .PD(1'b0),
	    .A(count[2]),
	    .PDRV0(1'b0),
	    .PDRV1(1'b0),
	    .PAD(count_pad[2]),
	    .Y(),
	    .DVDD(),
	    .DVSS(),
	    .VDD(),
	    .VSS()
    );
	
gf180mcu_fd_io__bi_t count3_cell(
      .CS(1'b0),
	    .SL(1'b0),
	    .IE(1'b0),
	    .OE(1'b1),
	    .PU(1'b0),
	    .PD(1'b0),
	    .A(count[3]),
	    .PDRV0(1'b0),
	    .PDRV1(1'b0),
	    .PAD(count_pad[3]),
	    .Y(),
	    .DVDD(),
	    .DVSS(),
	    .VDD(),
	    .VSS()
    );
	

endmodule
