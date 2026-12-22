/*································································
Centro de Investigación en Computación - IPN
Project:	gf180mcu_counter
Module: 	counter_tb.sv
Author:		Dr. Benito Granados Rojas
//································································*/
`timescale 1ns/1ps
module fifo16_tb;

parameter	DATA_WIDTH	= 32; 
parameter	DEPTH		= 16;

reg              			clk   	;  	// clock reg
reg              			rst   	; 	// active-low asynchronous reset
reg              		    rd_en 	; 	// read enable
reg              			wr_en 	; 	// write enable
reg 	[DATA_WIDTH-1:00]   data_i	; 	// data in bus

wire	[DATA_WIDTH-1:00]	data_o  ; 	// data out bus 
wire      		 			empty   ; 	// empty fifo flag
wire      					full    ; 	// full fifo flag

//-------------------------------------------------------------------
// Device Under Test (DUT) Instance
//-------------------------------------------------------------------

fifo16_DATA_WIDTH32_DEPTH16 #(DATA_WIDTH) DUT (
.clk   		(clk),
.rst  		(rst),
.rd_en    	(rd_en),
.wr_en   	(wr_en),
.data_i   	(data_i),
.data_o   	(data_o),
.empty    	(empty    ),
.full     	(full     )
);

//-------------------------------------------------------------------
// Testbench Initialization
//-------------------------------------------------------------------

initial 
begin	: initialize
	clk 	= 1'b0;
	rd_en 	= 1'b0;
	wr_en 	= 1'b0;
	data_i	= {DATA_WIDTH{1'b0}};
end

initial
begin : reset_ops
	rst = 1'b1;
	#10;
	rst = 1'b0;
	#10;
	rst = 1'b1;
end

//-------------------------------------------------------------------
// Stimuli
//-------------------------------------------------------------------

initial
begin: wr_rd_ops
	rd_en = 0;
	wr_en = 1;
	# 240
	random_writesreads();
	rd_en = 1;
	wr_en = 0;
	# 240
	random_writesreads();
	rd_en = 0;
	wr_en = 0;
	# 50
	$info("Simulation completed  ✅ ✅ ✅");
	$finish;
end

always #5	clk = ~clk;

always #10	data_i  = $urandom();

//-------------------------------------------------------------------
// Tasks Definitions
//-------------------------------------------------------------------

task random_writesreads();
begin
	repeat (25)
	begin
		rd_en = $random();
		wr_en = $random();
		#10;		
	end
end
endtask

//-------------------------------------------------------------------
// FSDB Dump
//-------------------------------------------------------------------

initial begin
	$fsdbDumpfile("waveform.fsdb");
	$fsdbDumpvars(0, DUT, "+all");	
end

//-------------------------------------------------------------------
// SDF Backannotation
//-------------------------------------------------------------------
/*
initial begin
    $sdf_annotate("../constraints/gf180mcu_counter.sdf", DUT);
end
*/
//-------------------------------------------------------------------

endmodule
