`include "ctrl_unit.v"

module ctl_test ();
	reg clock, reset;
	// Butterfly control veriable 
	wire [35:0] Twiddle_Factor; //Twiddle Factor 
	
	// Ram  control veriable 
	wire wr_en_mm;
  	wire intf_mm;
  	wire [2:0] wr_addr_ntt;
  	
  	// AGU cantrol veriables 
  	wire [1:0] stage;
	wire start_agu;
	wire [2:0] Stride;        
	
	
ctrl_unit dut (
    	.clock(clock), 
    	.reset(reset),
     
	// Butterfly control veriable 
	.Twiddle_Factor(Twiddle_Factor), //Twiddle Factor 
	
	// Ram  control veriable 
	.wr_en_mm(wr_en_mm),
  	.intf_mm(intf_mm),
  	.wr_addr_ntt(wr_addr_ntt),
  	
  	// AGU cantrol veriables    
	.start_agu(start_agu),
	.Stride(Stride) );        // Stride or Gap
	
always #5 clock = ~clock;	
	
initial begin 
	$fsdbDumpfile("ctl_test");
	$fsdbDumpvars(0,ctl_test);
end

initial begin 
	clock =0;
    	reset =0;
    	repeat(2) @(posedge clock);
    
    	@(posedge clock)
    	reset = 1;
    	
    	#150 $finish;
end

endmodule
	
	
	
	
	
	
