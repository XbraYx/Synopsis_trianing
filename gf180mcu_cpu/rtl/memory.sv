module memory #(
    parameter WIDTH = 8,
    parameter DEPTH = 256
)(
    input  logic                  clk,
    input  logic                  rst,

    input  logic                  memoryWrite,
    input  logic                  memoryRead,

    input  logic [WIDTH-1:0]      address,
    input  logic [WIDTH-1:0]      data_in,

    output logic [WIDTH-1:0]      data_out
);

    logic [WIDTH-1:0] mem [0:DEPTH-1];

    integer i;

    //---------------------------------------
    // RESET + WRITE
    //---------------------------------------

    always_ff @(posedge clk or negedge rst)
    begin

        if(!rst)
        begin

            for(i=0;i<DEPTH;i=i+1)
                mem[i] <= 1'b1;

        end

        else if(memoryWrite)
        begin

            mem[address] <= data_in;

        end

    end

    //---------------------------------------
    // READ
    //---------------------------------------

    always_comb
    begin

        if(memoryRead)
            data_out = mem[address];
        else
            data_out = 1'b0;

    end

endmodule