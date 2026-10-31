`include "AGU.v"

module AGU_tb ();
reg clock;
reg reset;
reg start;
reg [2:0] G;
wire [11:0] out_A;
wire [11:0] out_B;

AGU_gen dut(
    .clock(clock), 
    .reset(reset), 
    .start(start), 
    .G(G), //stride / gap
    .out_A(out_A),
    .out_B(out_B)
    );


always #5 clock = ~clock;
    
initial begin
    $fsdbDumpfile("agu_test");
    $fsdbDumpvars(0,AGU_tb);
    
    clock =0;
    reset =0;
    repeat(2) @(posedge clock);
    
    @(posedge clock) begin
    	reset = 1;
    	G = 4; /// 1 /// 2
    	start=1;
    end
    #200 $finish;
end 
initial begin 
	$monitor("Time=%0t | A0=%d A1=%d A2=%d A3=%d | B0=%d B1=%d B2=%d B3=%d",
        $time,
        dut.A[0], dut.A[1], dut.A[2], dut.A[3],
        dut.B[0], dut.B[1], dut.B[2], dut.B[3]
    );
end


endmodule
