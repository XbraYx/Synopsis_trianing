/*---------------------------------------------------------
    FPV PROPERTIES
    CPU
---------------------------------------------------------*/

module fv_cpu
(
    input logic clk,
    input logic rst,

    input logic cpu_rdy,
    input logic zero,
    input logic error,
    input logic memoryRead,
    input logic memoryWrite,
    input logic [2:0] opcode,
    input logic out_error_reg_en,
    input logic aluin_reg_en,
    input logic alu_result,
    input logic operand_a,
    input logic operand_b,
    input logic [7:0]   output_reg_q,
    input logic alu_error,
    input logic alu_zero,
    input logic din_1,
    input logic dout_low,
    input logic dout_high,
    input logic selmux2
);


//--------------------------------------------------
// COVERS
//--------------------------------------------------

cov_fpv_cpu_reset:
cover property (
    @(posedge clk)
    rst
);

cov_fpv_cpu_fetch:
cover property (
    @(posedge clk)
    disable iff(!rst)
    control.current_state == 2'b00
);

cov_fpv_cpu_load:
cover property (
    @(posedge clk)
    disable iff(!rst)
    control.current_state == 2'b01
);

cov_fpv_cpu_execute:
cover property (
    @(posedge clk)
    disable iff(!rst)
    control.current_state == 2'b10
);

cov_fpv_cpu_full_cycle:
cover property (
    @(posedge clk)
    disable iff(!rst)

    control.current_state == 2'b00
    ##1
    control.current_state == 2'b01
    ##1
    control.current_state == 2'b10
);

// nuevos
cov_add:
cover property (@(posedge clk)
disable iff(!rst)
opcode == 3'b000);

cov_sub:
cover property (@(posedge clk)
disable iff(!rst)
opcode == 3'b001);

cov_mul:
cover property (@(posedge clk)
disable iff(!rst)
opcode == 3'b010);

cov_div:
cover property (@(posedge clk)
disable iff(!rst)
opcode == 3'b011);

cov_load:
cover property (@(posedge clk)
disable iff(!rst)
opcode == 3'b101);


cov_store:
cover property (@(posedge clk)
disable iff(!rst)
opcode == 3'b110);

cov_load_path: cover property (@(posedge clk) memoryRead && selmux2);
cov_store_path: cover property (@(posedge clk) memoryWrite);
cov_last_address: cover property (@(posedge clk) din_1 == 8'hFF);
cov_read_last_address: cover property (@(posedge clk) memoryRead && din_1==8'hFF);
cov_write_last_address: cover property (@(posedge clk) memoryWrite && din_1==8'hFF);
cov_write_then_read:
cover property (
@(posedge clk)
memoryWrite
##[1:10]
memoryRead
);

cover property(@(posedge clk) zero);
cover property(@(posedge clk) error);


//--------------------------------------------------
// ASSERTIONS
//--------------------------------------------------

ast_fpv_cpu_mem_exclusive:
assert property (
    @(posedge clk)
    disable iff(!rst)
    !(memoryRead && memoryWrite)
);

ast_fpv_cpu_ready_fetch:
assert property (
    @(posedge clk)
    disable iff(!rst)
    cpu_rdy |-> (control.current_state == 2'b00)
);

ast_fpv_cpu_read_execute:
assert property (
    @(posedge clk)
    disable iff(!rst)
    memoryRead |-> (control.current_state == 2'b10)
);

ast_fpv_cpu_write_fetch:
assert property (
    @(posedge clk)
    disable iff(!rst)
    memoryWrite |-> (control.current_state == 2'b00)
);

ast_fpv_cpu_valid_state:
assert property (
    @(posedge clk)
    disable iff(!rst)
    control.current_state inside {2'b00,2'b01,2'b10}
);


//--------------------------------------------------
// FSM TRANSITIONS
//--------------------------------------------------

ast_fpv_cpu_fetch_to_load:
assert property (
    @(posedge clk)
    disable iff(!rst)
    (control.current_state == 2'b00)
    |=>
    (control.current_state == 2'b01)
);

ast_fpv_cpu_load_to_execute:
assert property (
    @(posedge clk)
    disable iff(!rst)
    (control.current_state == 2'b01)
    |=>
    (control.current_state == 2'b10)
);

ast_fpv_cpu_execute_to_fetch:
assert property (
    @(posedge clk)
    disable iff(!rst)
    (control.current_state == 2'b10)
    |=>
    (control.current_state == 2'b00)
);

// Aqui son nuevas

ast_zero_flag:
assert property (@(posedge clk)
disable iff(!rst)
(out_error_reg_en && alu_result == 0)
|-> alu_zero);

ast_div0_error:
assert property (@(posedge clk)
disable iff(!rst)
(opcode == 3'b011 && operand_b == 0)
|-> alu_error);


ast_output_hold:
assert property (@(posedge clk)
disable iff(!rst)
!out_error_reg_en
|=> $stable(output_reg_q));

ast_rega_hold:
assert property (@(posedge clk)
disable iff(!rst)
!aluin_reg_en
|=> $stable(operand_a));

ast_regb_hold:
assert property (@(posedge clk)
disable iff(!rst)
!aluin_reg_en
|=> $stable(operand_b));


ast_div_by_zero_error: assert property (@(posedge clk) disable iff(!rst) (opcode==3'b011 && operand_b==0) |-> alu_error);
ast_dout_low_mapping: assert property (@(posedge clk) dout_low == output_reg_q[8-1:0]);

ast_dout_high_mapping: assert property (@(posedge clk) dout_high == output_reg_q[(2*8)-1:8]);
ast_load_selects_memory: assert property (@(posedge clk) disable iff(!rst) memoryRead |-> selmux2);
ast_store_selects_alu: assert property (@(posedge clk) disable iff(!rst) (opcode==3'b110) |-> !selmux2);
ast_mem_rw_exclusive: assert property (@(posedge clk) disable iff(!rst) !(memoryRead && memoryWrite));


assert property(@(posedge clk)
    memoryRead |-> selmux2);
assert property(@(posedge clk)
    !memoryRead |-> !selmux2);
assert property(@(posedge clk)
    memoryWrite |-> !memoryRead);
assert property(@(posedge clk)
    out_error_reg_en |-> !cpu_rdy);
assert property(@(posedge clk)
    cpu_rdy |-> control.current_state == control.FETCH);




endmodule


bind cpu fv_cpu fv_cpu_inst (
    .clk(clk),
    .rst(rst),

    .cpu_rdy(cpu_rdy),
    .zero(zero),
    .error(error),

    .memoryRead(memoryRead),
    .memoryWrite(memoryWrite),
    .opcode(opcode),
    .out_error_reg_en(out_error_reg_en),
    .aluin_reg_en(aluin_reg_en),
    .alu_result(alu_result),
    .operand_a(operand_a),
    .operand_b(operand_b),
    .output_reg_q(output_reg_q),
    .din_1(din_1),
    .dout_low(dout_low),
    .dout_high(dout_high),
    .selmux2(selmux2)
);
