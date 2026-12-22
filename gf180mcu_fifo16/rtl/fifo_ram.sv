/*------------------------------------------------------------------
			InnovaBienestar de México S.A.P.I. de C.V.
						Proyecto Kutsari
Project:	FIFO 16
Module: 	fifo_ram.sv
Author:		Dr. Benito Granados Rojas
//----------------------------------------------------------------*/

module fifo_ram #(parameter 
	DATA_WIDTH	= 32, 								
	DEPTH		= 16	   						 
)    (
 input              		clk    	,  
 input              		rd_en  	,	// read enable
 input              		wr_en  	,	// write enable
 input	[DATA_WIDTH-1:00]	data_i 	, 	// data in bus
 input	[$clog2(DEPTH)-1:0]	wr_addr	,	// write address
 input	[$clog2(DEPTH)-1:0]	rd_addr	,	// read address
 output	[DATA_WIDTH-1:00]	data_o  	// data out bus

);

//-------------------------------------------------------------------
// Synchronous Write & Asynchronous Read (@rd_en)
//-------------------------------------------------------------------

reg [DATA_WIDTH-1:0] ram [DEPTH-1:0];   // FIFO RAM block 

always @ (posedge clk) begin
if (wr_en) 
	ram[wr_addr] <= data_i;
end
assign data_o = rd_en ? ram[rd_addr] : {DATA_WIDTH{1'b0}};

endmodule