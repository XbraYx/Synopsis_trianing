module ALU #(
    parameter WIDTH = 8
)(
    input  logic [WIDTH-1:0] operand_a,
    input  logic [WIDTH-1:0] operand_b,

    input  logic [2:0]       opcode,

    input  logic             nvalid_data,

    output logic [(2*WIDTH)-1:0] result,
    output logic                 zero,
    output logic                 error,
    output logic                 invalid_data
);

    logic [(2*WIDTH)-1:0] op_a_ext;
    logic [(2*WIDTH)-1:0] op_b_ext;

    assign op_a_ext = {{WIDTH{1'b0}}, operand_a};
    assign op_b_ext = {{WIDTH{1'b0}}, operand_b};

    always_comb begin

        result       = '0;
        error        = 1'b0;
        invalid_data = 1'b0;

        if (nvalid_data) begin

            invalid_data = 1'b1;
            error        = 1'b1;

        end
        else begin

            case(opcode)

                //----------------------------------
                // ADD
                //----------------------------------
                3'b000:
                    result = op_a_ext + op_b_ext;

                //----------------------------------
                // SUB
                //----------------------------------
                3'b001:
                    result = op_a_ext - op_b_ext;

                //----------------------------------
                // MUL
                //----------------------------------
                3'b010:
                    result = operand_a * operand_b;

                //----------------------------------
                // DIV
                //----------------------------------
                3'b011:
                begin

                    if(operand_b == 0)
                    begin
                        result = '0;
                        error  = 1'b1;
                    end
                    else
                    begin
                        result = op_a_ext / op_b_ext;
                    end

                end

                //----------------------------------
                // NOP
                //----------------------------------
                3'b100:
                    result = '0;

                //----------------------------------
                // LOAD
                //----------------------------------
                3'b101:
                    result = '0;

                //----------------------------------
                // STORE
                //----------------------------------
                3'b110:
                    result = operand_a + operand_b;

                //----------------------------------
                // RESERVED
                //----------------------------------
                default:
                begin
                    result = '0;
                    error  = 1'b1;
                end

            endcase

        end

    end

    assign zero = (result == '0);

endmodule