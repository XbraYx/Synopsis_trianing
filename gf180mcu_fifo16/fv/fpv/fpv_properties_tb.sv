/*································································
			InnovaBienestar de México S.A.P.I. de C.V.
						Proyecto Kutsari
Project:	FIFO 16
Module: 	fpv_properties_tb.sv
Author:		Dr. Benito Granados Rojas
//································································*/

module fv_fifo16 #(parameter 
	DATA_WIDTH	= 32, 								
	DEPTH		= 16,		   						 
	DEPTH_P     = $clog2(DEPTH)
)    (
 input              			clk   	,  
 input              			rst   	, 
 input              		    rd_en 	, // señal de halitacion de lectura
 input              			wr_en 	, // señal de hablitacion de escritura
 input 		[DATA_WIDTH-1:00]   data_i	, // bus de datos       de entrada

 input		[DATA_WIDTH-1:00]	data_o  , // bus de datos       de salida 
 input      		 			empty   , // señal de fifo vacia
 input      					full	,  // señal de fifo totalmente llena

 // Internal FPV variables
 wire 				wr_en_w,
 wire				rd_en_w,
 wire [DEPTH_P-1:0]	wr_pt,
 wire [DEPTH_P-1:0]	rd_pt,
 wire [DEPTH_P:0] 	entries
);

memo # (.DATA_WIDTH(32), .DEPTH(16)) fv_memo_inst (
.clk     (clk),	
.rd_en   (rd_en_w),	
.wr_en   (wr_en_w),	
.data_i  (data_i),	
.wr_addr (wr_pt),	
.rd_addr (rd_pt),	
.data_o  (data_o)
);

//-------------------------------------------------------------------
// ASSUMPTIONS
//-------------------------------------------------------------------
	
    asm_fpv_entries_max_16:	assume property (@(posedge clk) (entries <= DEPTH));
    //asm_fpv_no_reads:       assume property (@(posedge clk) (rd_en == 0));

//-------------------------------------------------------------------
// COVERS
//-------------------------------------------------------------------
    cov_fpv_fifo_generic_reset_high:				cover property (@(posedge clk) rst);
	//cov_fpv_fifo_generic_reset_low: 				cover property (@(posedge clk) ~rst);
	cov_fpv_fifo_generic_wr_pt_equal_rd_pt:			cover property (@(posedge clk) disable iff(!rst) (wr_pt == rd_pt));
	cov_fpv_fifo_generic_entries_equal_E:			cover property (@(posedge clk) disable iff(!rst) (entries == 16));
	cov_fpv_fifo_generic_E: 						cover property (@(posedge clk) disable iff(!rst) (DEPTH == 16));
	cov_fpv_fifo_generic_empty_set: 				cover property (@(posedge clk) disable iff(!rst) empty);
	cov_fpv_fifo_generic_wr_pt_greater_than_rd_pt:	cover property (@(posedge clk) disable iff(!rst) (wr_pt > rd_pt));
	cov_fpv_fifo_generic_rd_pt_greater_than_wr_pt:	cover property (@(posedge clk) disable iff(!rst) (rd_pt > wr_pt));
	cov_fpv_fifo_generic_entries_greater_than_zero:	cover property (@(posedge clk) disable iff(!rst) (entries > 0));
	cov_fpv_fifo_generic_wr_pt_is_zero:				cover property (@(posedge clk) disable iff(!rst) (wr_pt == 0));
	cov_fpv_fifo_generic_rd_pt_is_zero:				cover property (@(posedge clk) disable iff(!rst) (rd_pt == 0));
	cov_fpv_fifo_generic_entries:					cover property (@(posedge clk) disable iff(!rst) (entries == (DEPTH - rd_pt + wr_pt)%DEPTH));
	cov_fpv_fifo_generic_read_when_empty:			cover property (@(posedge clk) disable iff(!rst) (empty && rd_en));

//-------------------------------------------------------------------
// ASSERTIONS 
//-------------------------------------------------------------------

	ast_fpv_fifo_no_empty_after_full: 				assert property (@(posedge clk) disable iff(!rst) full |=> ~empty);
    ast_fpv_fifo_no_empty_and_full_simultaneously:	assert property (@(posedge clk) disable iff(!rst) 1'b1 |-> ~(full && empty));

	//->
	ast_fpv_fifo_wr_pt_stable_if_no_write: 		    assert property (@(posedge clk) disable iff(!rst) !wr_en |=> $stable(wr_pt)); ///
	ast_fpv_fifo_rd_pt_stable_if_no_read: 			assert property (@(posedge clk) disable iff(!rst) !rd_en |=> $stable(rd_pt));
	ast_fpv_fifo_empty_if_wr_and_rd_when_empty: 	assert property (@(posedge clk) disable iff(!rst) empty && wr_en && rd_en |=> $stable(rd_pt) && entries == 1);
	ast_fpv_fifo_no_full_after_empty: 				assert property (@(posedge clk) disable iff(!rst) empty |=> ~full);
	ast_fpv_read_when_empty:	            		assert property (@(posedge clk) disable iff(!rst) (empty && rd_en) |=> ($stable(rd_pt)));  				
 	ast_fpv_write_when_full:	            		assert property (@(posedge clk) disable iff(!rst) (full && wr_en) |=> $stable(wr_pt)); 

	ast_fpv_read_and_write_when_full:	    		assert property (@(posedge clk) disable iff(!rst) (full && rd_en && wr_en) |=> $stable(wr_pt) && rd_pt == ($past(rd_pt) + 1)%DEPTH); 
 	ast_fpv_read_and_write_when_empty:	    		assert property (@(posedge clk) disable iff(!rst) (empty && wr_en && rd_en) |=> $stable(rd_pt)&& wr_pt == ($past(wr_pt) + 1)%DEPTH);
	ast_fpv_fifo_not_rd_nor_wr:	        			assert property (@(posedge clk) disable iff(!rst) (!rd_en && !wr_en) |=> $stable(empty) && $stable(full) && $stable(wr_pt) && $stable(rd_pt) &&  $stable(entries));
	ast_fpv_empty_wr_pt_equal_rd_pt:	        	assert property (@(posedge clk) disable iff(!rst) (empty) |-> (wr_pt == rd_pt));

	ast_fpv_entries_rd_pt_not_equal_wr_pt:	   		assert property (@(posedge clk) disable iff(!rst) (entries != 0 && entries != DEPTH) |-> (rd_pt != wr_pt));
	ast_fpv_not_full_nor_empty_rd_pt_not_eq_wr_pt:  assert property (@(posedge clk) disable iff(!rst) (!full && !empty) |-> (rd_pt != wr_pt));

	ast_fpv_empty_and_full_not_asserted:			assert property (@(posedge clk) disable iff(!rst) 1'b1 |-> !(full && empty));
	ast_fpv_no_empty_after_full:	        		assert property (@(posedge clk) disable iff(!rst) (full) |=> !empty);
	ast_fpv_no_full_after_empty:	        		assert property (@(posedge clk) disable iff(!rst) (empty) |=> !full);

	ast_fpv_empty_or_full_when_wr_pt_equal_rd_pt:	assert property (@(posedge clk) disable iff(!rst) (wr_pt == rd_pt) |-> (full || empty));
	ast_fpv_entries_not_minus1:						assert property (@(posedge clk)	disable iff(!rst) entries == 5'b00000 |=> !(entries == 5'b11111));
	ast_fpv_entries_max_16:							assert property (@(posedge clk)	disable iff(!rst) entries == 5'b10000 |=> !(entries == 5'b10001));


	ast_fpv_number_entries_fifo:	        		assert property (@(posedge clk) disable iff(!rst) (entries != 0 && entries != DEPTH) |-> entries == (DEPTH - rd_pt + wr_pt)%DEPTH);

	ast_fpv_entries_zero_is_empty:					assert property (@(posedge clk) disable iff(!rst) entries == 0 |-> empty);
	ast_fpv_if_full_or_empty_rd_pt_equal_wr_pt:		assert property (@(posedge clk) disable iff(!rst) empty || full |-> rd_pt == wr_pt);

//-------------------------------------------------------------------
// Concurrent assertion extended format examples
//-------------------------------------------------------------------
    /*
    property ast_fpv_fifo_no_empty_after_full;
        @(posedge clk) disable iff(!rst) full |=> !empty;
    endproperty
    no_empty_after_full: assert property(ast_fpv_fifo_no_empty_after_full);
    */  	
    /*
    property ast_fpv_fifo_no_empty_and_full_simultaneously;
            @(posedge clk) disable iff(!rst) 1'b1 |-> ~(full && empty);
    endproperty
    no_empty_and_full_simultaneously: assert property (ast_fpv_fifo_no_empty_and_full_simultaneously);
    */

//-------------------------------------------------------------------
endmodule

bind fifo16 fv_fifo16 fv_fifo16_inst(.*);
