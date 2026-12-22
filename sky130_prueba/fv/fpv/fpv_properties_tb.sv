/*································································
Centro de Investigación en Computación - IPN
Project:	prueba
Module: 	fpv_properties_tb.sv
Author:		Dr. Benito Granados Rojas | Proyecto Kutsari
//································································*/

module fv_prueba #()  
(
 input  clk,  
 input  rst, 

 input      [3:0]   time_counter, 	// contador de ciclos
 input      [1:0]   state, 	// estado de la máquina
 input 		[2:0]   S1	, 	// Semaforo 1
 input		[2:0]	S2 	// Semaforo 2
);

//-------------------------------------------------------------------
// ASSUMPTIONS
//-------------------------------------------------------------------
	
    //asm_fpv_assumption_1:	assume property (@(posedge clk) (variable_1 <= value_1));
    //asm_fpv_assumption_2:	assume property (@(posedge clk) (variable_2 <= value_2));
    
//-------------------------------------------------------------------
// COVERS
//-------------------------------------------------------------------
    cov_fpv_cover_rst_high: 	cover property (@(posedge clk) rst);
	cov_fpv_cover_reset_low: 	cover property (@(posedge clk) !rst);
	cov_fpv_cover_time_counter_6: 	cover property (@(posedge clk) disable iff(!rst) (time_counter == 6));
    cov_fpv_cover_time_counter_0: 	cover property (@(posedge clk) disable iff(!rst) (time_counter == 0));
    cov_fpv_cover_state_0: 	cover property (@(posedge clk) disable iff(!rst) (state == 0));
    cov_fpv_cover_state_1: 	cover property (@(posedge clk) disable iff(!rst) (state == 1));


//-------------------------------------------------------------------
// ASSERTIONS 
//-------------------------------------------------------------------

	ast_fpv_assertion_count: 	assert property (@(posedge clk) disable iff(rst) (time_counter < 6) |=> (time_counter == $past(time_counter)+1));
    ast_fpv_assertion_S1_S2: 	assert property (@(posedge clk) disable iff(rst) (S1 == 3'b001) || (S2 == 3'b100));
    ast_fpv_assertion_S1_S2_yellow: 	assert property (@(posedge clk) disable iff(rst) (S1 == 3'b010) || (S2 == 3'b010));
    ast_fpv_assertion_S1_S2_green: 	assert property (@(posedge clk) disable iff(rst) (S1 == 3'b010) || (S2 == 3'b010));
    ast_fpv_assertion_S1_S2_red: 	assert property (@(posedge clk) disable iff(rst) (S1 == 3'b001) || (S2 == 3'b001));
    ast_fpv_assertion_rst_S2_yellow: 	assert property (@(posedge clk) disable iff(rst) (rst || (S2 == 3'b100)));
    ast_fpv_assertion_rst_S2_green: 	assert property (@(posedge clk) disable iff(rst) (rst || (S2 == 3'b010)));
    ast_fpv_assertion_rst_S1_yellow: 	assert property (@(posedge clk) disable iff(rst) (rst || (S1 == 3'b010)));
    ast_fpv_assertion_rst_S1_red: 	assert property (@(posedge clk) disable iff(rst) (rst || (S1 == 3'b001)));

//-------------------------------------------------------------------
// Concurrent assertion extended format examples
//-------------------------------------------------------------------
    /*
    property ast_fpv_assertion_1;
        @(posedge clk) disable iff(!rst) antecedent |-> consequent;
    endproperty
    assertion_1: assert property(ast_fpv_assertion_1);
    */  	
    /*
    property ast_fpv_assertion_2;
            @(posedge clk) disable iff(!rst) antecedent |=> consequent;
    endproperty
    assertion_2: assert property (ast_fpv_assertion_2);
    */

//-------------------------------------------------------------------
endmodule

bind prueba fv_prueba fv_prueba_inst(.*);