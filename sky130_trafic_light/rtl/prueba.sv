module prueba (
    input clk,
    input rst,
    output reg [2:0] S1,
    output reg [2:0] S2
);

reg [3:0] time_counter;  // Contador de ciclos
reg [2:0] state;         // Estado de la máquina
reg toggle;  

// Códigos de color: 001=rojo, 010=verde, 100=amarillo
localparam RED    = 3'b001;
localparam GREEN  = 3'b010;
localparam YELLOW = 3'b100;
localparam OFF    = 3'b000;

always @(posedge clk) begin
    if (rst) begin
        time_counter <= 0;
        state <= 0;
        toggle <= 0;
        S1 <= GREEN;
        S2 <= RED;
    end else begin
        case (state)
            0: begin  // Primer estado arranca el semaforo para S1 en verde durante 5 tiempos y S2 en rojo
                if (time_counter < 4) begin
                    S1 <= GREEN;
                    S2 <= RED;
                    time_counter <= time_counter + 1;
                end  else begin // pasa al siguiente estado y vuelve el contador a 0
                    state <= 1;
                    time_counter <= 0;
                end
            end
            
            1: begin  // Segundo estado ahora se hace el cambio de S1 en verde a amarillo durante 2 tiempos mientras S2 se queda en rojo
                if (time_counter < 2) begin
                    S1 <= YELLOW;
                    S2 <= RED;
                    time_counter <= time_counter + 1;
                end  else begin
                    state <= 2;
                    time_counter <= 0;
                end
            end
            2: begin  // Parpadeo de amarillo S1
                if (time_counter < 4) begin
                    S2 <= RED;
                    if (toggle)
                        S1 <= YELLOW;
                    else
                        S1 <= OFF;
                    toggle <= ~toggle;  // Alterna cada ciclo de reloj
                    time_counter <= time_counter + 1;
                end else begin
                    S1 <= OFF;
                    state <= 3;
                    time_counter <= 0;
                    toggle <= 0;  // Reinicia el toggle
                end
            end

            3: begin  // Cuarto estado ahora S2 esta en verde y S1 en rojo durante 5 tiempos
                if (time_counter < 4) begin
                    S1 <= RED;
                    S2 <= GREEN;
                    time_counter <= time_counter + 1;
                end  else begin
                    state <= 4;
                    time_counter <= 0;
                end
            end
            4: begin  // Quinto estado ahora se hace el cambio de S2 en verde a amarillo durante 2 tiempos mientras S1 se queda en rojo
                if (time_counter < 2) begin
                    S1 <= RED;
                    S2 <= YELLOW;
                    time_counter <= time_counter + 1;
                end  else begin
                    state <= 5;
                    time_counter <= 0;
                end
            end

            5: begin  // Parpadeo de amarillo S2
                if (time_counter < 4 ) begin
                    S1 <= RED;
                    if (toggle)
                        S2 <= YELLOW;
                    else
                        S2 <= OFF;
                    toggle <= ~toggle;  // Alterna cada ciclo de reloj
                    time_counter <= time_counter + 1;
                end else begin
                    S2 <= OFF;
                    state <= 0;  // Vuelve al primer estado
                    time_counter <= 0;
                    toggle <= 0;  // Reinicia el toggle
                end
            end
            default: begin
                state <= 0;
                time_counter <= 0;
                toggle <= 0;
                S1 <= GREEN;
                S2 <= RED;
            end

        endcase
    end
end

endmodule