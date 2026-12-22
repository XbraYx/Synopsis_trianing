module counter(
	input clk,
	input rst_n,
	input [3:0]d_in,
	input load,
	input en,
	output logic [3:0]count	
	);
//timeunit 1ns;
//timeprecision 1ps;

always_ff @(posedge clk or negedge rst_n)
begin
   if (!rst_n)
       count <= 0;
   else if (load)
       count <= d_in;
   else if (en)	   
	   count <= count+1;
end


endmodule