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
 input      [2:0]   state, 	// estado de la máquina
 input 		[2:0]   S1	, 	// Semaforo 1
 input		[2:0]	S2, 	// Semaforo 2
 input              toggle
);
// Códigos de color: 001=rojo, 010=verde, 100=amarillo
localparam RED    = 3'b001;
localparam GREEN  = 3'b010;
localparam YELLOW = 3'b100;
localparam OFF    = 3'b000;

//-------------------------------------------------------------------
// ASSUMPTIONS
//-------------------------------------------------------------------
	
    //asm_fpv_assumption_1:	assume property (@(posedge clk) (variable_1 <= value_1));
    //asm_fpv_assumption_2:	assume property (@(posedge clk) (variable_2 <= value_2));
    
//-------------------------------------------------------------------
// COVERS
//-------------------------------------------------------------------
	cov_fpv_cover_reset_low: 	cover property (@(posedge clk) !rst);

cov_full_cycle:

cover property (
    @(posedge clk)

    state == 0
    ##[1:$] state == 1
    ##[1:$] state == 2
    ##[1:$] state == 3
    ##[1:$] state == 4
    ##[1:$] state == 5
    ##[1:$] state == 0
);

// FALLAR
//-------------------------------------------------------------------
// FLASHING COVERS
//-------------------------------------------------------------------

cover property (
    @(posedge clk)
    state == 2 &&
    S1 == OFF
);

cover property (
    @(posedge clk)
    state == 2 &&
    S1 == YELLOW
);

cover property (
    @(posedge clk)
    state == 5 &&
    S2 == OFF
);

cover property (
    @(posedge clk)
    state == 5 &&
    S2 == YELLOW
);

//parpadeo
cover property (
    @(posedge clk)

    state==2 &&
    toggle==1 &&
    S1==OFF
);

cover property (
    @(posedge clk)

    state==2 &&
    toggle==0 &&
    S1==YELLOW
);


cover property (
    @(posedge clk)

    state==5 &&
    toggle==1 &&
    S2==OFF
);

cover property (
    @(posedge clk)

    state==5 &&
    toggle==0 &&
    S2==YELLOW
);




//-------------------------------------------------------------------
// ASSERTIONS 
//-------------------------------------------------------------------


ast_no_two_green:
assert property (
    @(posedge clk)
    disable iff(rst)
    !(S1 == 3'b010 && S2 == 3'b010)
);

ast_no_two_yellow:
assert property (
    @(posedge clk)
    disable iff(rst)
    !(S1 == 3'b100 && S2 == 3'b100)
);

ast_time_counter_max4:
assert property (
    @(posedge clk)
    disable iff(rst)
    time_counter <= 4
);

ast_no_two_off:
assert property (
    @(posedge clk)
    disable iff(rst)
    !(S1 == 3'b000 && S2 == 3'b000)
);

ast_always_one_red:
assert property (
    @(posedge clk)
    disable iff(rst)
    (S1 == 3'b001) || (S2 == 3'b001)
);

ast_valid_s1_encoding:
assert property (
    @(posedge clk)
    disable iff(rst)
    (S1 == 3'b001) ||
    (S1 == 3'b010) ||
    (S1 == 3'b100) ||
    (S1 == 3'b000)
);

ast_valid_s2_encoding:
assert property (
    @(posedge clk)
    disable iff(rst)
    (S2 == 3'b001) ||
    (S2 == 3'b010) ||
    (S2 == 3'b100) ||
    (S2 == 3'b000)
);

ast_state_range:
assert property (
    @(posedge clk)
    disable iff(rst)
    state <= 5
);

// FALLAR

ast_state1_outputs:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state == 1)
    |=> 
    (S1 == YELLOW && S2 == RED)
);

ast_state2_outputs:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state == 2)
    |->
    (
        S2 == RED &&
        (S1 == OFF || S1 == YELLOW)
    )
);

ast_state3_outputs:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state == 3)
    |=>
    (S1 == RED && S2 == GREEN)
);


ast_state4_outputs:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state == 4)
    |=>
    (S1 == RED && S2 == YELLOW)
);


ast_state5_outputs:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state == 5)
    |->
    (
        S1 == RED &&
        (S2 == OFF || S2 == YELLOW)
    )
);

//parpadeo

ast_state2_toggle0:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state==2 && toggle==0)
    |=>
    (S1==OFF)
);

ast_state2_toggle1:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state==2 && toggle==1)
    |=>
    (S1==YELLOW)
);
ast_state5_toggle0:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state==5 && toggle==0)
    |=>
    (S2==OFF)
);


ast_state5_toggle1:
assert property (
    @(posedge clk)
    disable iff(rst)

    (state==5 && toggle==1)
    |=>
    (S2==YELLOW)
);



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