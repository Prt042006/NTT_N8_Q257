`timescale 1ns / 1ps
`include "AGU.v"
`include "mem_9_8.v"
module NTT (
    input clock, reset, intf, 
    input [8:0] nttIN);

reg [1:0] stage;    
reg [8:0] tw_p0_ntt, tw_p1_ntt, tw_p2_ntt, tw_p3_ntt;   //Twiddle Factor 
reg [2:0] Stride;        // Stride or Gap
reg [2:0] wr_addr_ntt;
reg start_agu; 
reg wr_en_ntt; 
reg rd_en_ntt;

localparam N = 'd8; 

//wire [8:0] m2bta0;
//wire [8:0] m2btb0;
//wire [8:0] m2bta1;
//wire [8:0] m2btb1;
//wire [8:0] m2bta2;
//wire [8:0] m2btb2;
//wire [8:0] m2bta3;
//wire [8:0] m2btb3;
wire [2:0] agu2mm_a0;
wire [2:0] agu2mm_a1;
wire [2:0] agu2mm_a2;
wire [2:0] agu2mm_a3;
wire [2:0] agu2mm_b0;
wire [2:0] agu2mm_b1;
wire [2:0] agu2mm_b2;
wire [2:0] agu2mm_b3;

//wire [8:0] bt2mm_a0;
//wire [8:0] bt2mm_b0;
//wire [8:0] bt2mm_a1;
//wire [8:0] bt2mm_b1;
//wire [8:0] bt2mm_a2;
//wire [8:0] bt2mm_b2;
//wire [8:0] bt2mm_a3;
//wire [8:0] bt2mm_b3;

memory_9_8 RAM
  (.clock(clock),
  .reset(reset),
  .wr_en_mm(wr_en_ntt),
  .rd_en_mm(rd_en_ntt),
  .intf_mm(intf),
  .wr_addr_mm(wr_addr_ntt),
  
  
  .rd_addrA0(agu2mm_a0),
  .rd_addrB0(agu2mm_b0),
  .rd_addrA1(agu2mm_a1),
  .rd_addrB1(agu2mm_b1),
  .rd_addrA2(agu2mm_a2),
  .rd_addrB2(agu2mm_b2),
  .rd_addrA3(agu2mm_a3),
  .rd_addrB3(agu2mm_b3),
  
  .data_in(nttIN),
  
  
  .data_inA0(bt2mm_a0),
  .data_inB0(bt2mm_b0),
  .data_inA1(bt2mm_a1),
  .data_inB1(bt2mm_b1),
  .data_inA2(bt2mm_a2),
  .data_inB2(bt2mm_b2),
  .data_inA3(bt2mm_a3),
  .data_inB3(bt2mm_b3),
  
  .data_outA0(m2bta0),
  .data_outB0(m2btb0),
  .data_outA1(m2bta1),
  .data_outB1(m2btb1),
  .data_outA2(m2bta2),
  .data_outB2(m2btb2),
  .data_outA3(m2bta3),
  .data_outB3(m2btb3) );
  
  
AGU_gen Address_gen(
    .clock(clock), 
    .reset(reset), 
    .start(intf), 
    .G(Stride), //stride / gap
    .out_A({agu2mm_a3, agu2mm_a2, agu2mm_a1, agu2mm_a0}),
    .out_B({agu2mm_b3, agu2mm_b2, agu2mm_b1, agu2mm_b0})
    );


 // butterfly bt0 (.A(m2bta0), .B(m2btb0), .W(tw_p0_ntt), .top(bt2mm_a0), .btm(bt2mm_b0) );
 // butterfly bt1 (.A(m2bta1), .B(m2btb1), .W(tw_p1_ntt), .top(bt2mm_a1), .btm(bt2mm_b1) );
  //butterfly bt2 (.A(m2bta2), .B(m2btb2), .W(tw_p2_ntt), .top(bt2mm_a2), .btm(bt2mm_b2) );
 // butterfly bt3 (.A(m2bta3), .B(m2btb3), .W(tw_p3_ntt), .top(bt2mm_a3), .btm(bt2mm_b3) );


always @(*) begin 
    Stride = N >> (stage + 1);
    case (stage)
        2'd0: begin
            tw_p0_ntt = 3'd0;
            tw_p1_ntt = 3'd1;
            tw_p2_ntt = 3'd2;
            tw_p3_ntt = 3'd3;
        end
        2'd1: begin
            tw_p0_ntt = 3'd0;
            tw_p1_ntt = 3'd2;
            tw_p2_ntt = 3'd0;
            tw_p3_ntt = 3'd2;
        end
        2'd2: begin
            tw_p0_ntt = 3'd0;
            tw_p1_ntt = 3'd0;
            tw_p2_ntt = 3'd0;
            tw_p3_ntt = 3'd0;
        end
    endcase 
end    


always @(negedge clock or negedge reset) begin
    if (!reset) begin
        tw_p0_ntt = 3'd0;
        tw_p1_ntt = 3'd0;
        tw_p2_ntt = 3'd0;
        tw_p3_ntt = 3'd0;
        stage = 2'b0;
        wr_addr_ntt <= 0;
        start_agu <= 0; 
        wr_en_ntt <= 0; 
        rd_en_ntt <= 0;
    end
    
    else begin 
        if (intf) begin
        	wr_addr_ntt <= wr_addr_ntt + 1;	
        	wr_en_ntt <= 1;
        	rd_en_ntt <= 0;
        end
        
        else begin 
        	rd_en_ntt <= ~rd_en_ntt;
        	wr_en_ntt <= ~wr_en_ntt;        	
        end
    end 
end
endmodule












