/*································································
Centro de Investigación en Computación - IPN
Project:	gf180mcu_counter
Module: 	counter.sv
Author:		Dr. Benito Granados Rojas
//································································*/

module counter #(parameter 
	DATA_WIDTH	= 16 								   						 
)    (
 input              			clk,  	// clock input
 input              			rst, 	// active-low asynchronous reset

 output	reg	[DATA_WIDTH-1:00]	q 		// data out bus 
);
//-------------------------------------------------------------------

always@(posedge clk or negedge rst) begin
	if (!rst)
		q <= {DATA_WIDTH{1'b0}};
	else
		q <= q + {{(DATA_WIDTH-1){1'b0}},{1'b1}};
end

endmodule
