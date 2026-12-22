module cpu #(
    parameter WIDTH = 8,
    parameter MEM_DEPTH = 256
)(
    input  logic              clk,
    input  logic              rst,

    input  logic [WIDTH-1:0]  din_1,
    input  logic [WIDTH-1:0]  din_2,
    input  logic [WIDTH-1:0]  din_3,

    input  logic [6:0]        cmd_in,

    output logic [WIDTH-1:0]  dout_high,
    output logic [WIDTH-1:0]  dout_low,

    output logic              cpu_rdy,
    output logic              zero,
    output logic              error
);

    //--------------------------------------------------
    // CONTROL SIGNALS
    //--------------------------------------------------
    //    logic alu_result;
    //logic operand_a;
    //logic operand_b;
    //logic [7:0] output_reg_q;
    //logic alu_zero;
    //logic alu_error;
    //logic din_1;  para formal
    //logic dout_low;
    //logic dout_high;
    //logic selmux2;


    // cualquier cosa borro de aqui arriba
    logic data_cmd_reg_en;

    logic aluin_reg_en;
    logic out_error_reg_en;

    logic memoryRead;
    logic memoryWrite;

    logic selmux2;
    logic nvalid_data;

    logic [1:0] in_select_a;
    logic [1:0] in_select_b;

    logic [2:0] opcode;

    //--------------------------------------------------
    // CMD REGISTER
    //--------------------------------------------------

    logic [6:0] cmd_reg_q;

    reg_en #(
        .WIDTH(7)
    ) cmd_reg (
        .clk(clk),
        .rst(rst),
        .en(data_cmd_reg_en),
        .d(cmd_in),
        .q(cmd_reg_q)
    );

    //--------------------------------------------------
    // CONTROL UNIT
    //--------------------------------------------------

    control control_inst (
        .clk(clk),
        .rst(rst),

        .cmd_in(cmd_reg_q),

        .cpu_rdy(cpu_rdy),

        .data_cmd_reg_en(data_cmd_reg_en),
        .aluin_reg_en(aluin_reg_en),
        .out_error_reg_en(out_error_reg_en),

        .memoryRead(memoryRead),
        .memoryWrite(memoryWrite),

        .selmux2(selmux2),

        .nvalid_data(nvalid_data),

        .in_select_a(in_select_a),
        .in_select_b(in_select_b),

        .opcode(opcode)
    );

    //--------------------------------------------------
    // MUX A
    //--------------------------------------------------

    logic [WIDTH-1:0] mux_a_out;

    always_comb begin

        case(in_select_a)

            2'b00: mux_a_out = din_1;
            2'b01: mux_a_out = din_2;
            2'b10: mux_a_out = din_3;
            2'b11: mux_a_out = dout_high;       // aqui nada mas ver como es que sabe que es ese ya sea separando el bus de reg_out u otra manera

            default: mux_a_out = '0;

        endcase

    end

    //--------------------------------------------------
    // MUX B
    //--------------------------------------------------

    logic [WIDTH-1:0] mux_b_out;

    always_comb begin

        case(in_select_b)

            2'b00: mux_b_out = din_1;
            2'b01: mux_b_out = din_2;
            2'b10: mux_b_out = din_3;
            2'b11: mux_b_out = dout_low;

            default: mux_b_out = '0;

        endcase

    end

    //--------------------------------------------------
    // REG_A
    //--------------------------------------------------

    logic [WIDTH-1:0] operand_a;

    reg_en #(
        .WIDTH(WIDTH)
    ) reg_a (
        .clk(clk),
        .rst(rst),
        .en(aluin_reg_en),
        .d(mux_a_out),
        .q(operand_a)
    );

    //--------------------------------------------------
    // REG_B
    //--------------------------------------------------

    logic [WIDTH-1:0] operand_b;

    reg_en #(
        .WIDTH(WIDTH)
    ) reg_b (
        .clk(clk),
        .rst(rst),
        .en(aluin_reg_en),
        .d(mux_b_out),
        .q(operand_b)
    );

    //--------------------------------------------------
    // ALU
    //--------------------------------------------------

    logic [(2*WIDTH)-1:0] alu_result;

    logic alu_zero;
    logic alu_error;
    logic invalid_data;

    ALU #(
        .WIDTH(WIDTH)
    ) alu_inst (

        .operand_a(operand_a),
        .operand_b(operand_b),

        .opcode(opcode),

        .nvalid_data(nvalid_data),

        .result(alu_result),

        .zero(alu_zero),
        .error(alu_error),

        .invalid_data(invalid_data)
    );

    //--------------------------------------------------
    // MEMORY
    //--------------------------------------------------

    logic [WIDTH-1:0] memory_data_out;

    memory #(
        .WIDTH(WIDTH),
        .DEPTH(MEM_DEPTH)
    ) memory_inst (

        .clk(clk),
        .rst(rst),

        .memoryWrite(memoryWrite),
        .memoryRead(memoryRead),

        .address(din_1),

        .data_in(dout_low),

        .data_out(memory_data_out)
    );

    //--------------------------------------------------
    // MUX2
    //--------------------------------------------------

    logic [(2*WIDTH)-1:0] mux2_out;

    always_comb begin

        if (selmux2) // NADA MAS CHECAR SI ESTA leyendo la memoria dependiendo de la intrucccion si no invertirlo
            mux2_out = {{WIDTH{1'b0}}, memory_data_out};
        else
            mux2_out = alu_result;

    end

    //--------------------------------------------------
    // OUTPUT REGISTER
    //--------------------------------------------------

    logic [(2*WIDTH)-1:0] output_reg_q;

    reg_en #(
        .WIDTH(2*WIDTH)
    ) output_reg (
        .clk(clk),
        .rst(rst),
        .en(out_error_reg_en),
        .d(mux2_out),
        .q(output_reg_q)
    );

    //--------------------------------------------------
    // FLAGS REGISTER
    //--------------------------------------------------

    always_ff @(posedge clk or negedge rst) begin

        if(!rst) begin
            zero  <= 1'b0;
            error <= 1'b0;
        end
        else if(out_error_reg_en) begin
            zero  <= alu_zero;
            error <= alu_error;
        end

    end

    //--------------------------------------------------
    // OUTPUTS
    //--------------------------------------------------

    assign dout_low  = output_reg_q[WIDTH-1:0];

    assign dout_high = output_reg_q[(2*WIDTH)-1:WIDTH];

endmodule