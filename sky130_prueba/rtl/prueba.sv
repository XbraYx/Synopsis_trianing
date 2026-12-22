module prueba (
    input clk,
    input rst,
    output reg [2:0] S1,
    output reg [2:0] S2
);

reg [3:0] time_counter;  // Contador de ciclos
reg [1:0] state;         // Estado de la máquina

// Códigos de color: 001=rojo, 010=verde, 100=amarillo
localparam RED    = 3'b001;
localparam GREEN  = 3'b010;
localparam YELLOW = 3'b100;

always @(posedge clk) begin
    if (rst) begin
        time_counter <= 0;
        state <= 0;
        S1 <= GREEN;
        S2 <= RED;
    end else begin
        case (state)
            0: begin  // S1 verde (5 tiempos), S1 amarillo (1 tiempo), S2 rojo (6 tiempos)
                if (time_counter < 5) begin
                    S1 <= GREEN;
                    S2 <= RED;
                    time_counter <= time_counter + 1;
                end else if (time_counter < 6) begin
                    S1 <= YELLOW;
                    S2 <= RED;
                    time_counter <= time_counter + 1;
                end else begin
                    state <= 1;
                    time_counter <= 0;
                end
            end
            
            1: begin  // S2 verde (5 tiempos), S2 amarillo (1 tiempo), S1 rojo (6 tiempos)
                if (time_counter < 5) begin
                    S1 <= RED;
                    S2 <= GREEN;
                    time_counter <= time_counter + 1;
                end else if (time_counter < 6) begin
                    S1 <= RED;
                    S2 <= YELLOW;
                    time_counter <= time_counter + 1;
                end else begin
                    state <= 0;
                    time_counter <= 0;
                end
            end
            2: begin


              
            end

            3: begin
              


            end
            4: begin
              
            end

            5: begin
              
            end

        endcase
    end
end

endmodule