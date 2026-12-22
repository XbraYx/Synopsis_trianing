/*································································
Centro de Investigación en Computación - IPN
Project:	counter
Module: 	fpv_properties_tb.sv
Author:		Dr. Benito Granados Rojas | Proyecto Kutsari
//································································*/

module fv_fifo16 #(parameter 
	DATA_WIDTH	= 32, 								
	DEPTH		= 16	
)    (
 input              			clk,  
 input              			rst, 

 input              		    rd_en, 	// read enable
 input              			wr_en, 	// write enable
 input 		[DATA_WIDTH-1:00]   data_i	, 	// data in bus
 input		[DATA_WIDTH-1:00]	data_o, 	// data out bus 
 input      		 			empty, 	// empty fifo flag
 input      					full      	// full fifo flag

);

//-------------------------------------------------------------------
// ASSUMPTIONS
//-------------------------------------------------------------------
	
//    asm_fpv_assumption_1:	assume property (@(posedge clk) (variable_1 <= value_1));
//    asm_fpv_assumption_2:	assume property (@(posedge clk) (variable_2 <= value_2));
    
//-------------------------------------------------------------------
// COVERS
//-------------------------------------------------------------------
    cov_fpv_cover_reset_high:	cover property (@(posedge clk) rst);
	cov_fpv_cover_reset_low: 	cover property (@(posedge clk) ~rst);
//	cov_fpv_cover_qgreaterthan255:	cover property (@(posedge clk) disable iff(!rst) (q > 255));
//	cov_fpv_cover_condition_2:	cover property (@(posedge clk) disable iff(!rst) (condition_2));
//	cov_fpv_cover_condition_3:	cover property (@(posedge clk) disable iff(!rst) (condition_3));


//-------------------------------------------------------------------
// ASSERTIONS 
//-------------------------------------------------------------------

	//ast_fpv_assertion_count: 	assert property (@(posedge clk) disable iff(!rst) q |=> q + 1);
    //ast_fpv_assertion_2:	assert property (@(posedge clk) disable iff(!rst) antecedent |=> consequent);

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

bind fifo16 fv_fifo16 fv_fifo16_inst(.*);
