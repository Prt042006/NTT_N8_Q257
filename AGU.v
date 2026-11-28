`timescale 1ns / 1ps

module AGU_gen(
    input clock, reset, start, 
    input [2:0] G, //stride / gap
    output wire [11:0] out_A,
    output wire [11:0] out_B
    );

reg [2:0] A [0:3];
reg [2:0] B [0:3];

assign out_A = {A[3],A[2],A[1],A[0]};
assign out_B = {B[3],B[2],B[1],B[0]};

//localparam IDLE = 'd0,
  //          sendAddr = 'd1;
reg [2:0] p;
    
always @(posedge clock or negedge reset) begin
    if (!reset) begin 
        for (p=3'd0;p<3'd4;p=p+3'd1) begin 
           A[p] <= 3'd0;
           B[p] <= 3'd0;
        end
        //state <= IDLE;
    end 
    else if(start) begin  
        //case(state)
            //IDLE: begin
                for (p=3'd0;p<3'd4;p=p+3'd1) begin
                    A[p] <= (3'd2 * G * (p / G)) + (p % G); 
                    B[p] <= (3'd2 * G * (p / G)) + (p % G) + G;
                end
            //state <= sendAddr;
            //end
            
            //sendAddr: begin 
            
            //end
            
            //default: state <= IDLE;
            
        //endcase    
    end
end    
endmodule
