module prueba (
    input clk,
    input rst,

    output reg [2:0] S1,
    output reg [2:0] S2,

    output reg [6:0] disp1,
    output reg [6:0] disp2
);

reg [3:0] time_counter;
reg [2:0] state;
reg toggle;

reg [3:0] countdown1;
reg [3:0] countdown2;

//--------------------------------------------------
// Colores
//--------------------------------------------------

localparam RED    = 3'b001;
localparam GREEN  = 3'b010;
localparam YELLOW = 3'b100;
localparam OFF    = 3'b000;

//--------------------------------------------------
// Estados
//--------------------------------------------------

localparam ST_S1_GREEN  = 3'd0;
localparam ST_S1_YELLOW = 3'd1;
localparam ST_S1_FLASH  = 3'd2;

localparam ST_S2_GREEN  = 3'd3;
localparam ST_S2_YELLOW = 3'd4;
localparam ST_S2_FLASH  = 3'd5;

//--------------------------------------------------
// Conversor 7 segmentos
//--------------------------------------------------

function [6:0] seven_seg;

input [3:0] num;

begin

    case(num)

        4'd0: seven_seg = 7'b1000000;
        4'd1: seven_seg = 7'b1111001;
        4'd2: seven_seg = 7'b0100100;
        4'd3: seven_seg = 7'b0110000;
        4'd4: seven_seg = 7'b0011001;
        4'd5: seven_seg = 7'b0010010;
        4'd6: seven_seg = 7'b0000010;
        4'd7: seven_seg = 7'b1111000;
        4'd8: seven_seg = 7'b0000000;
        4'd9: seven_seg = 7'b0010000;

        default:
            seven_seg = 7'b1111111;

    endcase

end

endfunction

//--------------------------------------------------
// Displays
//--------------------------------------------------

always @(*) begin
    disp1 = seven_seg(countdown1);
    disp2 = seven_seg(countdown2);
end

//--------------------------------------------------
// FSM
//--------------------------------------------------

always @(posedge clk) begin

    if (rst) begin

        state        <= ST_S1_GREEN;
        time_counter <= 0;
        toggle       <= 0;

        S1 <= GREEN;
        S2 <= RED;

        countdown1 <= 11;
        countdown2 <= 11;

    end
    else begin

        case (state)

        //--------------------------------------------------
        // Estado 0
        //--------------------------------------------------

        ST_S1_GREEN: begin

            S1 <= GREEN;
            S2 <= RED;

            countdown1 <= 11 - time_counter;
            countdown2 <= 11;

            if (time_counter < 4) begin
                time_counter <= time_counter + 1;
            end
            else begin
                state <= ST_S1_YELLOW;
                time_counter <= 0;
            end

        end

        //--------------------------------------------------
        // Estado 1
        //--------------------------------------------------

        ST_S1_YELLOW: begin

            S1 <= YELLOW;
            S2 <= RED;

            countdown1 <= 6 - time_counter;
            countdown2 <= 6;

            if (time_counter < 2) begin
                time_counter <= time_counter + 1;
            end
            else begin
                state <= ST_S1_FLASH;
                time_counter <= 0;
            end

        end

        //--------------------------------------------------
        // Estado 2
        //--------------------------------------------------

        ST_S1_FLASH: begin

            S2 <= RED;

            countdown1 <= 4 - time_counter;
            countdown2 <= 4;

            if (toggle)
                S1 <= YELLOW;
            else
                S1 <= OFF;

            toggle <= ~toggle;

            if (time_counter < 4) begin
                time_counter <= time_counter + 1;
            end
            else begin

                S1 <= OFF;

                state <= ST_S2_GREEN;

                time_counter <= 0;
                toggle <= 0;

            end

        end

        //--------------------------------------------------
        // Estado 3
        //--------------------------------------------------

        ST_S2_GREEN: begin

            S1 <= RED;
            S2 <= GREEN;

            countdown1 <= 11;
            countdown2 <= 11 - time_counter;

            if (time_counter < 4) begin
                time_counter <= time_counter + 1;
            end
            else begin
                state <= ST_S2_YELLOW;
                time_counter <= 0;
            end

        end

        //--------------------------------------------------
        // Estado 4
        //--------------------------------------------------

        ST_S2_YELLOW: begin

            S1 <= RED;
            S2 <= YELLOW;

            countdown1 <= 6;
            countdown2 <= 6 - time_counter;

            if (time_counter < 2) begin
                time_counter <= time_counter + 1;
            end
            else begin
                state <= ST_S2_FLASH;
                time_counter <= 0;
            end

        end

        //--------------------------------------------------
        // Estado 5
        //--------------------------------------------------

        ST_S2_FLASH: begin

            S1 <= RED;

            countdown1 <= 4;
            countdown2 <= 4 - time_counter;

            if (toggle)
                S2 <= YELLOW;
            else
                S2 <= OFF;

            toggle <= ~toggle;

            if (time_counter < 4) begin
                time_counter <= time_counter + 1;
            end
            else begin

                S2 <= OFF;

                state <= ST_S1_GREEN;

                time_counter <= 0;
                toggle <= 0;

            end

        end

        //--------------------------------------------------
        // Default
        //--------------------------------------------------

        default: begin

            state        <= ST_S1_GREEN;
            time_counter <= 0;
            toggle       <= 0;

            S1 <= GREEN;
            S2 <= RED;

        end

        endcase

    end

end

endmodule