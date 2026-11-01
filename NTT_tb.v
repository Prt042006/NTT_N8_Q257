`include "NTT.v"
module ntt_test ();
    reg clock, reset, intf;
    reg [8:0] nttIN_tb;
    integer i;

NTT dut (
	.clock(clock), 
	.reset(reset), 
	.intf(intf), 
    	.nttIN(nttIN_tb) );

initial begin
	clock = 0;
end

initial begin 
	$fsdbDumpfile("ntt_testbench");
	$fsdbDumpvars(0,ntt_test);
end

always clock = #5 ~clock;

initial begin 
	reset = 0;
	repeat(2) @(posedge clock);
	reset = 1;
	
	intf = 1 ;
	nttIN_tb = 0 ;
	#5;
	
	for (i=0;i<=7;i++) begin
		@(negedge clock) begin
			nttIN_tb = 1+({$random}%257);
		end
	end
	nttIN_tb = 0;
	
	intf = 0 ;#5;
	
	$display("DO_NEEEEEEEEEEEEEE");
	#200 $finish;
end
endmodule
	
		
