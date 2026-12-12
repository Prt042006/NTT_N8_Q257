module memory_9_8 
 (input clock,
  input reset,
  input wr_en_mm,
  input intf_mm,
  input [2:0] wr_addr_mm,
   
  input [2:0] rd_addrA0,
  input [2:0] rd_addrB0,
  input [2:0] rd_addrA1,
  input [2:0] rd_addrB1,
  input [2:0] rd_addrA2,
  input [2:0] rd_addrB2,
  input [2:0] rd_addrA3,
  input [2:0] rd_addrB3,
  
  input [8:0] data_in,
  output reg [8:0] data_out,
  
  input [8:0] data_inA0,
  input [8:0] data_inB0,
  input [8:0] data_inA1,
  input [8:0] data_inB1,
  input [8:0] data_inA2,
  input [8:0] data_inB2,
  input [8:0] data_inA3,
  input [8:0] data_inB3,
  
  output reg [8:0] data_outA0,
  output reg [8:0] data_outB0,
  output reg [8:0] data_outA1,
  output reg [8:0] data_outB1,
  output reg [8:0] data_outA2,
  output reg [8:0] data_outB2,
  output reg [8:0] data_outA3,
  output reg [8:0] data_outB3);
  
  reg [8:0] mem_loc [7:0];

  integer i;
  wire [2:0] rd_addr_cs;
  
assign rd_addr_cs = {wr_addr_mm[0],wr_addr_mm[1],wr_addr_mm[2]};

always @(posedge clock or negedge reset) begin 
    if (!reset) begin
        //wr_addr <= 0;
        for (i=0;i<8;i=i+1) begin
            mem_loc[i] <= 9'b0; 
        end
            data_outA0 <= 9'b0;
            data_outB0 <= 9'b0;
            data_outA1 <= 9'b0;
            data_outB1 <= 9'b0;
            data_outA2 <= 9'b0;
            data_outB2 <= 9'b0;
            data_outA3 <= 9'b0;
            data_outB3 <= 9'b0;
            data_out <=0;
        //data_outA <= 9'b0;
        //data_outB <= 9'b0;
    end
    
    //////////////////////////////////////////////
    //  wr_en_cs  intf_cs                       //
    //    0        0          mem to butterfly  //
    //    0        1          ntt output        //
    //    1        0	      butterfly to mem  //
    //    1        1          ntt input         //
    //////////////////////////////////////////////
    
    else begin
        
        if (wr_en_mm && intf_mm) begin 
          	// 1 1     ntt input
            	mem_loc[wr_addr_mm] <= data_in;
           
        end
        else if (wr_en_mm && !intf_mm) begin
                // 1 0     butterfly to mem
            	mem_loc[rd_addrA0] <= data_inA0;
            	mem_loc[rd_addrB0] <= data_inB0;
            	mem_loc[rd_addrA1] <= data_inA1;
           	mem_loc[rd_addrB1] <= data_inB1;
            	mem_loc[rd_addrA2] <= data_inA2;
            	mem_loc[rd_addrB2] <= data_inB2;
            	mem_loc[rd_addrA3] <= data_inA3;
            	mem_loc[rd_addrB3] <= data_inB3;
        end
        
        else if (!wr_en_mm && intf_mm) begin
                // 0 1     ntt output 
            	data_out <= mem_loc[rd_addr_cs];
        end
        
        else begin
            	// 0 0     mem to butterfly
		data_outA0 <= mem_loc[rd_addrA0];
        	data_outB0 <= mem_loc[rd_addrB0];
        	data_outA1 <= mem_loc[rd_addrA1];
        	data_outB1 <= mem_loc[rd_addrB1];
        	data_outA2 <= mem_loc[rd_addrA2];
        	data_outB2 <= mem_loc[rd_addrB2];
        	data_outA3 <= mem_loc[rd_addrA3];
        	data_outB3 <= mem_loc[rd_addrB3];
        end
    end
end
endmodule
