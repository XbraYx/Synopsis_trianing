`timescale 1ns/1ps
module cpu_tb;

    parameter DEPTH = 32;

    logic [DEPTH-1:0] instruction;
    logic [6:0]       cmdin;
    logic             clk;
    logic             rst;
    logic             init_en;
    logic [4:0]       init_addr;
    logic [DEPTH-1:0] init_data;

    logic [DEPTH-1:0] alu_result;
    logic             ready;
    logic             invalid_data;

    cpu #(.DEPTH(DEPTH)) DUT (
        .instruction(instruction),
        .cmdin(cmdin),
        .clk(clk),
        .rst(rst),
        .init_en(init_en),
        .init_addr(init_addr),
        .init_data(init_data),
        .dato_out('0),
        .alu_result(alu_result),
        .ready(ready),
        .invalid_data(invalid_data)
    );

    initial begin
        clk = 1'b0;
        rst = 1'b1;
        instruction = '0;
        cmdin = '0;

        #10;
        rst = 1'b0;
        #10;
        rst = 1'b1;
        #10;

        // Initialize register values
        $display("[%0t] Initializing registers...", $time);
        init_en = 1'b1;
        init_addr = 5'd1;
        init_data = 32'd4;  // R1 = 4
        @(posedge clk);
        init_addr = 5'd2;
        init_data = 32'd7;  // R2 = 7
        @(posedge clk);
        init_addr = 5'd3;
        init_data = 32'd2;  // R3 = 2
        @(posedge clk);
        init_en = 1'b0;
        @(posedge clk);

        $display("[%0t] Initial registers loaded: R1=4, R2=7, R3=2", $time);

        // Test 1: ADD R1 + R2 = 4 + 7 = 11
        test_add_r1_r2();

        // Test 2: MUL feedback + R3 = 11 * 2 = 22
        test_mul_feedback_r3();

        $display("[%0t] CPU functional verification completed successfully.", $time);
        $finish;
    end

    always #5 clk = ~clk;

    task automatic test_add_r1_r2();
        begin
            // Instruction format: rs1[4:0]=1, rs2[4:0]=2, rs3[4:0]=3, rd[4:0]=4
            instruction = {25'd0, 5'd4, 5'd3, 5'd2, 5'd1, 1'b0};
            // cmdin format: [6:5]=sel_a, [4:3]=sel_b, [2:0]=ALU_op
            // sel_a=00 (bus0/R1), sel_b=01 (bus1/R2), ALU_op=000 (ADD)
            cmdin = 7'b0000_01_000;  // [6:5]=00, [4:3]=01, [2:0]=000

            $display("[%0t] Starting ADD R1 + R2", $time);
            wait (ready == 1'b1);
            @(posedge clk);
            @(posedge clk);
            @(posedge clk);
            wait (ready == 1'b1);
            @(posedge clk);

            $display("[%0t] ADD result: 0x%0h (expected 0x%0h, invalid=%0b)", 
                     $time, alu_result, 32'd11, invalid_data);

            if (alu_result !== 32'd11) begin
                $error("ADD R1 + R2 failed: expected 11, got %0d", alu_result);
                $fatal;
            end
            if (invalid_data) begin
                $error("Unexpected invalid_data on ADD R1 + R2");
                $fatal;
            end
        end
    endtask

    task automatic test_mul_feedback_r3();
        begin
            // Instruction format: rs1[4:0]=1, rs2[4:0]=2, rs3[4:0]=3, rd[4:0]=5
            instruction = {25'd0, 5'd5, 5'd3, 5'd2, 5'd1, 1'b0};
            // cmdin format: [6:5]=sel_a, [4:3]=sel_b, [2:0]=ALU_op
            // sel_a=11 (feedback), sel_b=10 (bus2/R3), ALU_op=100 (MUL)
            cmdin = 7'b1110_10_100;  // [6:5]=11, [4:3]=10, [2:0]=100

            $display("[%0t] Starting MUL feedback + R3", $time);
            wait (ready == 1'b1);
            @(posedge clk);
            @(posedge clk);
            @(posedge clk);
            wait (ready == 1'b1);
            @(posedge clk);

            $display("[%0t] MUL result: 0x%0h (expected 0x%0h, invalid=%0b)", 
                     $time, alu_result, 32'd22, invalid_data);

            if (alu_result !== 32'd22) begin
                $error("MUL feedback + R3 failed: expected 22, got %0d", alu_result);
                $fatal;
            end
            if (invalid_data) begin
                $error("Unexpected invalid_data on MUL feedback + R3");
                $fatal;
            end
        end
    endtask

    initial begin
        $fsdbDumpfile("cpu_waveform.fsdb");
        $fsdbDumpvars(0, cpu_tb);
    end

endmodule
