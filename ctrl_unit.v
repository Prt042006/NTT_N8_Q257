`timescale 1ns / 1ps
`include "AGU.v"
`include "mem_9_8.v"
module ctrl_unit (
    	input clock, reset,
     
	// Butterfly control veriable 
	output [31:0] Twiddle_Factor; //Twiddle Factor 
	
	// Ram  control veriable 
	output reg wr_en_mm,
  	output reg intf_mm,
  	output reg [2:0] wr_addr_ntt,
  	
  	// AGU cantrol veriables 
  	output reg [1:0] stage,    
	output reg start_agu,
	output reg [2:0] Stride );        // Stride or Gap
	
 reg state; 	
 localparam N = 'd8;
 localparam idel = 'd0; 
 localparam data_incert = d1;
 localparam stage_1 = 'd2;
 localparam stage_2 = 'd3;
 localparam stage_3 = 'd4;
 integer i;
 
//////////////////////////////////////////////////////////////////
                    //Twiddle Factor RAM
 reg [8:0] Twiddle_Factor_ram [3:0]; 
 Twiddle_Factor_ram [0] = 1;
 Twiddle_Factor_ram [1] = 4;
 Twiddle_Factor_ram [2] = 16;
 Twiddle_Factor_ram [3] = 64;
//////////////////////////////////////////////////////////////////


always @(*) begin 
    case (stage)
        2'd0: begin
            Twiddle_Factor = Twiddle_Factor_ram [0];
            Twiddle_Factor = Twiddle_Factor_ram [1];
            Twiddle_Factor = Twiddle_Factor_ram [2];
            Twiddle_Factor = Twiddle_Factor_ram [3];
        end
        2'd1: begin
            Twiddle_Factor = Twiddle_Factor_ram [0];
            Twiddle_Factor = Twiddle_Factor_ram [2];
            Twiddle_Factor = Twiddle_Factor_ram [0];
            Twiddle_Factor = Twiddle_Factor_ram [2];
        end
        2'd2: begin
            Twiddle_Factor = Twiddle_Factor_ram [0];
            Twiddle_Factor = Twiddle_Factor_ram [0];
            Twiddle_Factor = Twiddle_Factor_ram [0];
            Twiddle_Factor = Twiddle_Factor_ram [0];
        end
    endcase 
end    

always @(posedge clock or negedge reset)begin 
	if(!reset) begin
		// Ram  control veriable
		wr_en_mm <= 0;
  		intf_mm <= 0;
  		wr_addr_ntt <= 0;
  		// AGU cantrol veriables 
		start_agu <= 0;
		Stride <= 1;  
		
		state = idel
	end 
	
	else begin 
		case (state)
		idel: begin 
			Stride <= 4;
			state <= data_incert;
		end 
		data_incert: begin
			wr_en_mm <= 1;
  			intf_mm <= 1;
  			for(i=0;i<=7;i=i+1) begin
  				wr_addr_ntt <= wr_addr_ntt + 1;
  				if(i==7) begin
  					state <= stage_1;
  					start_agu <= 1;
  				end
  			end
  			
		end
		stage_1: begin 
			Stride <= 2;
			state <= stage_2;
		end 
		
		stage_2: begin 
			Stride <= 1;
			state <= stage_2;
		end 
		
		stage_3: begin 
			wr_en_mm <= 0;
  		 	intf_mm <= 0;
  			wr_addr_ntt <= 0;
			start_agu <= 0;
			Stride <= 1;
		end 
		
		endcase
	end 
	 
endmodule












