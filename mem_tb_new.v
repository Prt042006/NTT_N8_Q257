`include "mem_9_8.v"

module mem_tb ();

  reg clock;
  reg reset;
  reg wr_en_tb;
  reg rd_en_tb;
  reg intf_tb;
  reg [2:0] wr_addr_tb;
  
  reg [2:0] rd_addrA0;
  reg [2:0] rd_addrB0;
  reg [2:0] rd_addrA1;
  reg [2:0] rd_addrB1;
  reg [2:0] rd_addrA2;
  reg [2:0] rd_addrB2;
  reg [2:0] rd_addrA3;
  reg [2:0] rd_addrB3;
  
  reg [8:0] data_in;
 
  reg [8:0] data_inA0;
  reg [8:0] data_inB0;
  reg [8:0] data_inA1;
  reg [8:0] data_inB1;
  reg [8:0] data_inA2;
  reg [8:0] data_inB2;
  reg [8:0] data_inA3;
  reg [8:0] data_inB3;
  
  wire [8:0] data_outA0;
  wire [8:0] data_outB0;
  wire [8:0] data_outA1;
  wire [8:0] data_outB1;
  wire [8:0] data_outA2;
  wire [8:0] data_outB2;
  wire [8:0] data_outA3;
  wire [8:0] data_outB3;

  integer i;
  
  
  
memory_9_8 dut (
  .clock(clock),
  .reset(reset),
  .wr_en_mm(wr_en_tb),
  .intf_mm(intf_tb),
  .wr_addr_mm(wr_addr_tb),
  
  .rd_addrA0(rd_addrA0),
  .rd_addrB0(rd_addrB0),
  .rd_addrA1(rd_addrA1),
  .rd_addrB1(rd_addrB1),
  .rd_addrA2(rd_addrA2),
  .rd_addrB2(rd_addrB2),
  .rd_addrA3(rd_addrA3),
  .rd_addrB3(rd_addrB3),
  
  .data_in(data_in),
  
  .data_inA0(data_inA0),
  .data_inB0(data_inB0),
  .data_inA1(data_inA1),
  .data_inB1(data_inB1),
  .data_inA2(data_inA2),
  .data_inB2(data_inB2),
  .data_inA3(data_inA3),
  .data_inB3(data_inB3),
  
  .data_outA0(data_outA0),
  .data_outB0(data_outB0),
  .data_outA1(data_outA1),
  .data_outB1(data_outB1),
  .data_outA2(data_outA2),
  .data_outB2(data_outB2),
  .data_outA3(data_outA3),
  .data_outB3(data_outB3)  );
  
always #5 clock = ~clock;

initial begin 
	$fsdbDumpfile("mem_test");
	$fsdbDumpvars(0,mem_tb);
end

initial begin
	clock = 0;
	reset = 0;
	repeat(2) @(posedge clock);
	reset = 1;
	intf_tb = 1;
	wr_en_tb = 1; 
	wr_addr_tb = 0;
	for (i=0;i<=7;i++) begin 
	
		data_in = 1+({$random}%257);
		
		@(posedge clock) begin
			$display("wr_addr_tb %d, data_in = %09b (%0d)",wr_addr_tb, data_in, data_in);
			wr_addr_tb = wr_addr_tb + 1;
			
		end
	end
  	
	display_memory;
	
	@(posedge clock) begin
  	
  	data_in = 0;
	wr_en_tb = 1;
	intf_tb = 0;
	
	 
	rd_addrA0=7;
        rd_addrB0=6;
  	rd_addrA1=5;
  	rd_addrB1=4;
  	rd_addrA2=3;
  	rd_addrB2=2;
  	rd_addrA3=1;
  	rd_addrB3=0;
  	
  	data_inA0=11;
   	data_inB0=12;
  	data_inA1=13;
  	data_inB1=14;
  	data_inA2=15;
  	data_inB2=16;
  	data_inA3=17;
  	data_inB3=18;
  	end
  	
	display_memory;
  	display_read;
  	
  	@(posedge clock) begin
  	rd_addrA0=0;
        rd_addrB0=7;
  	rd_addrA1=6;
  	rd_addrB1=5;
  	rd_addrA2=4;
  	rd_addrB2=3;
  	rd_addrA3=2;
  	rd_addrB3=1;
  	
  	data_inA0=14;
   	data_inB0=15;
  	data_inA1=16;
  	data_inB1=17;
  	data_inA2=18;
  	data_inB2=19;
  	data_inA3=20;
  	data_inB3=21;
  	end
  	
	display_memory;
  	display_read;
  	
  	@(posedge clock) begin
  	rd_addrA0=1;
        rd_addrB0=0;
  	rd_addrA1=7;
  	rd_addrB1=6;
  	rd_addrA2=5;
  	rd_addrB2=4;
  	rd_addrA3=3;
  	rd_addrB3=2;
  	
  	data_inA0=34;
   	data_inB0=35;
  	data_inA1=36;
  	data_inB1=37;
  	data_inA2=38;
  	data_inB2=39;
  	data_inA3=30;
  	data_inB3=31;
  	end
  	
	display_memory;
  	display_read;
  	
  	
  	#40 $finish;
end





task display_memory;
integer j;
begin
    $display("\n========== MEMORY CONTENTS ==========");
    for (j = 0; j < 8; j = j + 1) begin
        $display("MEM[%0d] = %09b (%0d)",
                  j, dut.mem_loc[j], dut.mem_loc[j]);
    end
    $display("=====================================\n");
end
endtask




task display_read;
begin
    $display("\n================ READ RESULTS ================");
    $display("PORT | ADDRESS | DATA (BIN)  | DATA (DEC)");
    $display("----------------------------------------------");

    $display(" A0  |    %0d    | %09b | %0d", 
    	     rd_addrA0, data_outA0, data_outA0);

    $display(" B0  |    %0d    | %09b | %0d", 
             rd_addrB0, data_outB0, data_outB0);

    $display(" A1  |    %0d    | %09b | %0d", 
             rd_addrA1, data_outA1, data_outA1);

    $display(" B1  |    %0d    | %09b | %0d", 
             rd_addrB1, data_outB1, data_outB1);

    $display(" A2  |    %0d    | %09b | %0d", 
             rd_addrA2, data_outA2, data_outA2);

    $display(" B2  |    %0d    | %09b | %0d", 
             rd_addrB2, data_outB2, data_outB2);

    $display(" A3  |    %0d    | %09b | %0d", 
             rd_addrA3, data_outA3, data_outA3);

    $display(" B3  |    %0d    | %09b | %0d", 
             rd_addrB3, data_outB3, data_outB3);

    $display("==============================================\n");
end
endtask
  
endmodule 
  
  
  
  
