/*----------------------------------------------------------------
			InnovaBienestar de México S.A.P.I. de C.V.
						Proyecto Kutsari
Project:	FIFO 16
Module: 	fifo16.sv
Author:		Dr. Benito Granados Rojas
//----------------------------------------------------------------*/

module fifo16 #(parameter 
	DATA_WIDTH	= 32, 								
	DEPTH		= 16		   						 
)    (
 input              			clk   	,  	// clock input
 input              			rst   	, 	// active-low asynchronous reset
 input              		    rd_en 	, 	// read enable
 input              			wr_en 	, 	// write enable
 input 		[DATA_WIDTH-1:00]   data_i	, 	// data in bus

 output		[DATA_WIDTH-1:00]	data_o  , 	// data out bus 
 output      		 			empty   , 	// empty fifo flag
 output      					full      	// full fifo flag
);

//-------------------------------------------------------------------
// Internal Registers
//-------------------------------------------------------------------

reg			[$clog2(DEPTH)-1:0]	entries;  	// active fifo entries
reg			[$clog2(DEPTH)-1:0]	wr_pt;    	// write pointer    
reg			[$clog2(DEPTH)-1:0]	rd_pt;		// read pointer

//-------------------------------------------------------------------
// Internal Signals
//-------------------------------------------------------------------

wire                    		full_w;
wire                   			empty_w;
wire 							wr_en_w;
wire 							rd_en_w;

assign full_w   = (entries == DEPTH); 		 
assign empty_w  = (entries == 0); 			
assign full = full_w;
assign empty = empty_w;

assign wr_en_w = (wr_en && !full_w && rst) ? 1'b1 : 1'b0;
assign rd_en_w = (rd_en && !empty_w && rst) ? 1'b1 : 1'b0;
 		
//-------------------------------------------------------------------
// RAM Module Instance
//-------------------------------------------------------------------

fifo_ram fifo_ram (
.clk     (clk),	
.rd_en   (rd_en_w),	
.wr_en   (wr_en_w),	
.data_i  (data_i),	
.wr_addr (wr_pt),	
.rd_addr (rd_pt),	
.data_o  (data_o)
);

//-------------------------------------------------------------------
// Registers Management
//-------------------------------------------------------------------

always @(posedge clk, negedge rst)
begin
  if (rst == 0) begin				   	   	// registers reset
		rd_pt  	<= {$clog2(DEPTH){1'b0}};
		wr_pt  	<= {$clog2(DEPTH){1'b0}}; 
	 	entries <= {{$clog2(DEPTH)+1}{1'b0}};
  end
  else  begin 
	  case ({rd_en,wr_en}) 					// read/write	 
	   	  	
			2'b01: begin  			  		// write
				if (!full_w) begin
					wr_pt 	<= (wr_pt + 4'h1);
					entries	<=  entries + 5'h01;
				end
			end
	   		
			2'b10: begin     	  	  		// read
	   	  		if (!empty_w) begin             
	   	  	    	rd_pt    <= (rd_pt + 4'h1); 
					entries <=  entries - 5'h01;
	   	  	  	end	  	
	   	  	end
	   	  	
			2'b11: begin                  	// read + write   	  	  
	   	  	  	if (empty_w) begin              
				    wr_pt    <= (wr_pt + 4'h1);
					entries <=  entries + 5'h01;
	   	  	  	end
				else if (full_w) begin              
	   	  	       	rd_pt    <= (rd_pt + 4'h1);
					entries <=  entries - 5'h01;
	   	  	  	end
				else begin              
				    wr_pt    <= (wr_pt + 4'h1);
	   	  	       	rd_pt    <= (rd_pt + 4'h1);
	   	  	  	end
	   	  	end  

	   	  	default: begin  				// default
					wr_pt <= wr_pt;
					rd_pt <= rd_pt;
					entries <= entries;
			  	end					   		
	   endcase
	end
end

//-------------------------------------------------------------------

endmodule
