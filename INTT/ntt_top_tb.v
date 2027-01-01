`include "NTT_TOP.v"
module ntt_test ();
        reg clock, reset, NTT_start;  
        reg [8:0] nttIN;
        wire [8:0] nttOUT;
        wire done;
        integer i;
        
NTT_top dut(
    .clock(clock), 
    .reset(reset), 
    .NTT_start(NTT_start),
    .nttIN(nttIN),
    .nttOUT(nttOUT),
    .done(done) );
        
always #5 clock = ~clock;       
        
initial begin 
        $fsdbDumpfile("ntt_test");
        $fsdbDumpvars(0,ntt_test, "+mda");
        //$fsdbDumpMDA(ntt_test.dut.RAM.mem_loc);
end

initial begin 
	reset =1;
	#5;
        clock =0;
        reset =0;
        NTT_start =0;
        repeat(2) @(posedge clock);
        i=0;
        @(posedge clock)
        reset = 1;
        
        @(posedge clock)
        NTT_start=1;
        //repeat(8)begin
            //@(posedge clock);
                        //nttIN = i+1;
                        //i = i+1;
                        //nttIN = ({$random} % 256) + 1;
                        //nttIN = 0;      
        //end
        @(posedge clock);
          nttIN = 36;
        @(posedge clock);
          nttIN = 174;
        @(posedge clock);
          nttIN = 189;
        @(posedge clock);
          nttIN = 45; 
        @(posedge clock);
          nttIN = 253;
        @(posedge clock);
          nttIN = 204;
        @(posedge clock);
          nttIN = 60;
        @(posedge clock);
          nttIN = 75;   
          
        #5;   
        NTT_start =0;  
        
        $display("\n========== NTT INPUT ==========");
        display_memory;
        
        #400;
        $display("\n========== OUTPUT of NTT ==========");
        display_memory;
        
        #15 $finish;
end

task display_memory;
integer j;
begin
    //$display("\n========== MEMORY CONTENTS ==========");
    for (j = 0; j < 8; j = j + 1) begin
        $display("MEM[%0d] = %09b (%0d)",
                  j, dut.RAM.mem_loc[j], dut.RAM.mem_loc[j]);
    end
    $display("=====================================\n");
end
endtask
endmodule
        
