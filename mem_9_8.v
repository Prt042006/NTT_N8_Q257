module memory_9_8 
 (input clock,
  input reset,
  input wr_en_mm,
  input rd_en_mm,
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
  
  reg [8:0] mem_loc [0:7];
  

  integer i;  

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
        //data_outA <= 9'b0;
        //data_outB <= 9'b0;
    end
    else begin
        if (wr_en_mm && !rd_en_mm && intf_mm) begin 
            mem_loc[wr_addr_mm] <= data_in;
           // mem_loc[!wr_addr_mm] <= 9'bz;
        end
        
        else if (wr_en_mm && !rd_en_mm && !intf_mm) begin
            mem_loc[0] <= data_inA0;
            mem_loc[1] <= data_inB0;
            mem_loc[2] <= data_inA1;
            mem_loc[3] <= data_inB1;
            mem_loc[4] <= data_inA2;
            mem_loc[5] <= data_inB2;
            mem_loc[6] <= data_inA3;
            mem_loc[7] <= data_inB3;
            //if (data_in) // addr increment only when data is send 
               // wr_addr <= wr_addr + 1;
        end
        else if (!wr_en_mm && rd_en_mm && !intf_mm) begin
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
