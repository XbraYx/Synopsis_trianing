module control (
    input  logic       clk,
    input  logic       rst,

    input  logic [6:0] cmd_in,

    output logic       aluin_reg_en,   // habilita flip-flop de entrada A/B para ALU
    output logic       data_cmd_reg_en,      // habilita flip-flop de entrada cmd
    output logic       memoryWrite,     // habilita escritura en memoria (para STORE)
    output logic       memoryRead,      // habilita lectura de memoria (para LOAD)
    output logic       selmux2,     // selecciona dato que va a la salida
    output logic       cpu_rdy,     // nada mas indica que el cpu está listo para recibir la siguiente instrucción (durante FETCH)
    output logic       out_error_reg_en,      // habilita flip-flop de salida de la ALU para almacenar resultado (durante EXECUTE)
    output logic       nvalid_data,     // indica que se está intentando usar un resultado de ALU no válido (feedback) como entrada

    output logic [1:0] in_select_a,   // selecciona fuente para entrada A de la ALU: 00=reg_A, 01=reg_B, 10=reg_C, 11=feedback
    output logic [1:0] in_select_b,   // selecciona fuente para entrada B de la ALU: 00=reg_A, 01=reg_B, 10=reg_C, 11=feedback
    output logic [2:0] opcode       // opcode para ALU: 0000=ADD, 0001=SUB, 0010=AND, 0011=OR, 0100=MUL, 0101=NOR, 0110=SLT (otros valores reservados)
);

    //-----------------------------------------
    // FSM STATES
    //-----------------------------------------

    typedef enum logic [1:0] {
        FETCH   = 2'b00,
        LOAD    = 2'b01,
        EXECUTE = 2'b10
    } state_t;

    state_t current_state;
    state_t next_state;

    //-----------------------------------------
    // Registered instruction
    //-----------------------------------------

    logic [6:0] cmd_reg;

    //-----------------------------------------
    // Previous result valid flag
    //-----------------------------------------

    logic result_valid;

    //-----------------------------------------
    // State register
    //-----------------------------------------

    always_ff @(posedge clk or negedge rst)
    begin
        if(!rst)
            current_state <= FETCH;
        else
            current_state <= next_state;
    end

    //-----------------------------------------
    // Instruction register
    //-----------------------------------------

    //-----------------------------------------
    // Result valid tracking
    //-----------------------------------------

    always_ff @(posedge clk or negedge rst)
    begin
        if(!rst)
            result_valid <= 1'b0;

        else if(current_state == EXECUTE)
            result_valid <= 1'b1;
    end

    //-----------------------------------------
    // Next-state logic
    //-----------------------------------------

    always_comb
    begin

        next_state = current_state;

        case(current_state)

            FETCH:
                next_state = LOAD;

            LOAD:
                next_state = EXECUTE;

            EXECUTE:
                next_state = FETCH;

            default:
                next_state = FETCH;

        endcase

    end

    //-----------------------------------------
    // Decode instruction
    //-----------------------------------------

    always_comb
    begin

        in_select_a = cmd_in[6:5];
        in_select_b = cmd_in[4:3];

        opcode = {1'b0, cmd_in[2:0]};

    end

    //-----------------------------------------
    // Invalid feedback detection
    //-----------------------------------------

    always_comb
    begin

        nvalid_data = 1'b0;

        if(
            ((in_select_a == 2'b11) ||
             (in_select_b == 2'b11))
             &&
             !result_valid
          )
            nvalid_data = 1'b1;

    end

    //-----------------------------------------
    // Output logic
    //-----------------------------------------

    always_comb
    begin

        //---------------------------------
        // Defaults
        //---------------------------------

        aluin_reg_en  = 1'b0;
        data_cmd_reg_en = 1'b0;
        memoryWrite   = 1'b0;
        memoryRead    = 1'b0;
        selmux2       = 1'b0;
        cpu_rdy       = 1'b0;
        out_error_reg_en = 1'b0;

        case(current_state)

            //---------------------------------
            // FETCH
            //---------------------------------

            FETCH:
            begin

                cpu_rdy       = 1'b1;

                // Capture next instruction
                data_cmd_reg_en = 1'b1;
                memoryWrite = 1'b0; // STORE writes during EXECUTE, no durante FETCH
                // STORE writes during FETCH
                if(cmd_in[2:0] == 3'b110)
                    memoryWrite = 1'b1;

            end

            //---------------------------------
            // LOAD
            //---------------------------------

            LOAD:
            begin

                aluin_reg_en = 1'b1;

            end

            //---------------------------------
            // EXECUTE
            //---------------------------------

            EXECUTE:
            begin
                out_error_reg_en = 1'b1; // NADA MAS CHECAR SI ESTA leyendo la memoria dependiendo de la intrucccion si no voltearlo
               // aluout_error_reg_en = 1'b1;
               memoryRead = 1'b0;

                // LOAD instruction
                if(cmd_in[2:0] == 3'b101)
                begin
                    memoryRead = 1'b1;
                    selmux2    = 1'b1;
                end

            end

        endcase

    end

endmodule