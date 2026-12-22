/*································································
			InnovaBienestar de México S.A.P.I. de C.V.
						Proyecto Kutsari
Project:	FIFO 16
Module: 	fifo16_tb.sv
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

fifo16 #(DATA_WIDTH) DUT (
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
initial begin : start 
clk = 0; 
rst = 1;
wr_en = 0;
rd_en = 0;
data_i = 0;


#20;
rst = 0;


	repeat(15) begin : full_write
			@(posedge clk);
			wr_en = 1;
			data_i = data_i +2 ;

	end

	@(posedge clk);
	wr_en = 0;



	repeat(DATA_WIDTH-1) begin : full_red
			@(posedge clk);
			rd_en = 1;
			data_i = data_i -1;
	end
	@(posedge clk);
	rd_en = 0;



	repeat(8) begin : mix
			@(posedge clk);
			wr_en = 1;
			data_i = data_i +1;
			rd_en = 1;
			data_i = data_i -1;


	end
	@(posedge clk);
	rd_en = 0;
	wr_en = 0;


	#1000;
	$info("Simulation completed  ✅ ✅ ✅");
	$finish;
end



initial begin
forever #10 clk = ~clk;
end

//-------------------------------------------------------------------
// Stimuli
//-------------------------------------------------------------------



//-------------------------------------------------------------------
// Tasks Definitions
//-------------------------------------------------------------------



//-------------------------------------------------------------------
// FSDB Dump
//-------------------------------------------------------------------

initial begin
	$fsdbDumpfile("waveform.fsdb");
	$fsdbDumpvars(0, DUT, "+all");	
end

//-------------------------------------------------------------------

endmodule