`timescale 1ns/1ps

module cpu_tb;

    parameter WIDTH = 8;
    parameter MEM_DEPTH = 256;

    //--------------------------------------------------
    // DUT Signals
    //--------------------------------------------------

    logic clk;
    logic rst;

    logic [WIDTH-1:0] din_1;
    logic [WIDTH-1:0] din_2;
    logic [WIDTH-1:0] din_3;

    logic [6:0] cmd_in;

    logic [WIDTH-1:0] dout_high;
    logic [WIDTH-1:0] dout_low;

    logic cpu_rdy;
    logic zero;
    logic error;

     logic memoryWrite;
     logic memoryRead;
     logic [WIDTH-1:0] address;
     logic [WIDTH-1:0] data_in;
     logic [WIDTH-1:0] data_out;

    //--------------------------------------------------
    // DUT
    //--------------------------------------------------

cpu_WIDTH8_MEM_DEPTH256 DUT (
    .clk(clk),
    .rst(rst),

    .din_1(din_1),
    .din_2(din_2),
    .din_3(din_3),

    .cmd_in(cmd_in),

    .dout_high(dout_high),
    .dout_low(dout_low),

    .cpu_rdy(cpu_rdy),
    .zero(zero),
    .error(error)
);

    //--------------------------------------------------
    // Clock
    //--------------------------------------------------

    always #5 clk = ~clk;

    //--------------------------------------------------
    // Waveforms
    //--------------------------------------------------

    initial begin
        $fsdbDumpfile("cpu.fsdb");
        $fsdbDumpvars(0,cpu_tb);
    end

    //--------------------------------------------------
    // Monitor
    //--------------------------------------------------

    always @(posedge clk) begin

        $display(
            "[%0t] cmd=%b d1=%0d d2=%0d d3=%0d dh=%0d dl=%0d ready=%b zero=%b error=%b",
            $time,
            cmd_in,
            din_1,
            din_2,
            din_3,
            dout_high,
            dout_low,
            cpu_rdy,
            zero,
            error
        );

    end

    //--------------------------------------------------
    // Test
    //--------------------------------------------------

    initial begin

        clk   = 0;
        rst   = 0;

        din_1 = 0;
        din_2 = 0;
        din_3 = 0;

        cmd_in = 0;

        //--------------------------------------------------
        // Reset
        //--------------------------------------------------

        #20;
        rst = 1;


        //--------------------------------------------------
        // Test 1
        // ADD
        // din_1 + din_2
        //--------------------------------------------------

        din_1 = 8'd4;
        din_2 = 8'd7;
        din_3 = 8'd0;

        // A=din1
        // B=din2
        // ADD

        cmd_in = 7'b00_01_000;
        #5;

        repeat(3) @(posedge clk);

        $display("\nADD RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);

        //--------------------------------------------------
        // Test 2
        // MUL feedback * din_3
        //--------------------------------------------------

        din_3 = 8'd2;

        // A=feedback(high)
        // B=feedback(low)
        // MUL

        cmd_in = 7'b10_11_010;

        repeat(3) @(posedge clk);

        $display("\nMUL RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);

        cmd_in = 7'b00_00_100; // NOP

        repeat(3) @(posedge clk);


        $display("\nNOP RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);

        cmd_in = 7'b01_10_001  ; // SUB din_2 - din_3

        repeat(3) @(posedge clk);


        $display("\nSUB RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);

        din_1 = 8'd15;
        din_2 = 8'd5;
        din_3 = 8'd0;

        
        cmd_in = 7'b00_01_011  ; // DIV din_1 / din_2

        repeat(3) @(posedge clk);

        $display("\nDIV RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);

        

        cmd_in = 7'b00_10_011  ; // DIV din_1 / 0

        repeat(3) @(posedge clk);

        $display("\nDIV RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);
        $display("error     = %b",error);
        $display("zero      = %b",zero);

        cmd_in = 7'b00_10_110  ; // Store feedback to dout

        repeat(3) @(posedge clk);

        $display("\nSTORE RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);
        $display("memory write should occur here", memoryWrite);
        $display("memory value at address %0d = %0d", address, data_in);

        cmd_in = 7'b01_00_101  ; // Load feedback to dout
        $display("\nLOAD RESULT");
        $display("dout_high = %0d",dout_high);
        $display("dout_low  = %0d",dout_low);
        $display("memory read should occur here", memoryRead);
        $display("memory output at address %0d = %0d", address, data_out);


         repeat(3) @(posedge clk);
        
        //--------------------------------------------------
        // Finish
        //--------------------------------------------------

        #70;

        $finish;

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

initial begin
    $sdf_annotate("../constraints/mapped_cpu_gf180mcu.sdf", DUT);
end

//-----------    

endmodule