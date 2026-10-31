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
  .rd_en_mm(rd_en_tb),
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
	reset = 0;
	repeat(2) @(posedge clock);
	reset = 1;
	intf_tb = 1;
	wr_en_tb = 1; 
	rd_en_tb = 0;
	wr_addr_tb = 0;
	for (i=0;i<=7;i++) begin
		@(posedge clock) begin 
			wr_addr_tb = wr_addr_tb + 1;
			data_in = 1+({$random}%7);
			$display  ("data_in %d,,",data_in);
		end 
	end
	wr_en_tb = 0;
	intf_tb = 0;
	rd_en_tb = 1;
	 
	rd_addrA0=1+({$random}%7);
        rd_addrB0=1+({$random}%7);
  	rd_addrA1=1+({$random}%7);
  	rd_addrB1=1+({$random}%7);
  	rd_addrA2=1+({$random}%7);
  	rd_addrB2=1+({$random}%7);
  	rd_addrA3=1+({$random}%7);
  	rd_addrB3=1+({$random}%7);
  	
  	$display  ("data_outA0 %d, data_outB0 %d data_outA1 %d ,data_outB1 %d ,data_outA2 %d ,data_outB2 %d ,data_outA3 %d ,data_outB3 %d",data_outA0, data_outB0, data_outA1, data_outB1, data_outA2, data_outB2, data_outA3, data_outB3);
  	
  	$display  ("rd_addrA0 %d, rd_addrB0 %d rd_addrA1 %d ,rd_addrB1 %d ,rd_addrA2 %d ,rd_addrB2 %d ,rd_addrA3 %d ,rd_addrB3 %d",rd_addrA0, rd_addrB0, rd_addrA1, rd_addrB1, rd_addrA2, rd_addrB2, rd_addrA3, rd_addrB3);
  	
  	#40 $finish;
end

//initial begin 
//	$monitor ("data_outA0 %d, data_outB0 %d data_outA1 %d ,data_outB1 %d ,data_outA2 %d ,data_outB2 %d ,data_outA3 %d ,data_outB3 %d",data_outA0, data_outB0, data_outA1, data_outB1, data_outA2, data_outB2, data_outA3, data_outB3);
//end
  
endmodule 
  
  
  
  
