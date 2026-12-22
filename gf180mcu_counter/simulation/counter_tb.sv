/*································································
Centro de Investigación en Computación - IPN
Project:	gf180mcu_counter
Module: 	counter_tb.sv
Author:		Dr. Benito Granados Rojas
//································································*/

`timescale 1ns/1ps
module counter_tb;

parameter	DATA_WIDTH	= 16; 		

reg              			clk;	// clock reg
reg              			rst; 	// active-low asynchronous reset

wire	[DATA_WIDTH-1:00]	q; 		// data out bus 


//-------------------------------------------------------------------
// Device Under Test (DUT) Instance
//-------------------------------------------------------------------

counter #(DATA_WIDTH) DUT (
	.clk(clk),
	.rst(rst),
	.q(q)
	);

//-------------------------------------------------------------------
// Testbench Initialization
//-------------------------------------------------------------------
initial begin : rst_ops
	clk = 1;
	rst = 0;
#100 rst = 1;
#500 rst = 0;
#100 rst = 1;
end

initial begin : stop
	#2000000;
	$info("Simulation completed  ✅ ✅ ✅");
	$finish;
end

initial begin
forever #10 clk = ~clk;
end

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
    $sdf_annotate("/path/to/timing_data.sdf", top_level_instance);
end
*/
//-------------------------------------------------------------------

endmodule