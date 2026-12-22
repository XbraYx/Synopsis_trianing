/*································································
			InnovaBienestar de México S.A.P.I. de C.V.
						Proyecto Kutsari
Project:	prueba
Module: 	prueba_tb.sv
Author:		Dr. Benito Granados Rojas
//································································*/

`timescale 1ns/1ps
module prueba_tb;


reg              			clk   	;  	// clock 
reg               		 rst   	; 	// active-high synchronous reset


wire	[2:0]		S1  ; 	// semaforo1
wire	[2:0]		S2  ; 	// semaforo2

reg [3:0] time_counter;  // Contador de ciclos
reg [1:0] state;         // Estado de la máquina
//-------------------------------------------------------------------
// Device Under Test (DUT) Instance
//-------------------------------------------------------------------

prueba DUT (
.clk   		(clk),
.rst  		(rst),
.S1   		(S1),
.S2   		(S2)
);

//-------------------------------------------------------------------
// Testbench Initialization
//-------------------------------------------------------------------
initial begin : start 
    clk = 0; 
    rst = 1;
    
    $display("=== Iniciando Simulación de Semáforos ===");
    $display("Código de colores: 001=Rojo | 010=Verde | 100=Amarillo");
    
    #20;
    rst = 0;
    
    $display("\n--- Reset desactivado, comienza simulación ---");
    #400;  // Aumenta a 300ns para ver al menos 2 ciclos completos
    rst = 1;
    #30;
    $display("\n--- Reset activado, finalizando simulación ---");
    rst = 0;
    #200;
    
    $info("Simulation completed ✅ ✅ ✅");
    $finish;
end

initial begin
    $monitor("%0t ns | rst=%b | state=%0d | time_counter=%0d | S1=%b | S2=%b", $time, rst, DUT.state, DUT.time_counter, S1, S2);
end

initial begin
    forever #10 clk = ~clk;
end

//-------------------------------------------------------------------
// Stimuli
//-------------------------------------------------------------------



//-------------------------------------------------------------------
// Tasks Definitions
//-------------------------------------------------------------------



//-------------------------------------------------------------------
// FSDB Dump
//-------------------------------------------------------------------

initial begin
	$fsdbDumpfile("waveform.fsdb");
	$fsdbDumpvars(0, DUT, "+all");	
end

//-------------------------------------------------------------------

endmodule