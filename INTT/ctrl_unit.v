`timescale 1ns / 1ps
module ctrl_unit (
    input clock, reset, NTT_start,
     
        // Butterfly control veriable 
        output reg [35:0] Twiddle_Factor_cs, //Twiddle Factor 
        
        // Ram  control veriable 
        output reg wr_en_cs,
        output reg intf_cs,
        output reg [2:0] wr_addr_cs,
        
        // AGU cantrol veriables   
        output reg start_agu_cs,
        output reg [2:0] Stride_cs,        // Stride_cs or Gap
        output reg Z,
        output reg done_cs );
        
 reg [3:0] state;       
 localparam N = 'd8;
 localparam idel = 'd0; 
 localparam data_incert = 'd1;
 localparam stage_1_bt_rd = 'd2;
 localparam stage_1_mem_rd = 'd3;
 localparam stage_2_bt_rd = 'd4;
 localparam stage_2_mem_rd = 'd5;
 localparam stage_3_bt_rd = 'd6;
 localparam stage_3_mem_rd = 'd7;
 localparam done_ntt_comp = 'd8;
 localparam mod_inv_multi_rd = 'd9;
 localparam mod_inv_multi_wr = 'd10;
 localparam read_memory = 'd11;
 integer i = 0;
 

//////////////////////////////////////////////////////////////////

                    //Twiddle Factor RAM
                    
 reg [8:0] Twiddle_Factor_cs_ram [3:0]; 
 
 //assign Twiddle_Factor_cs = ({Twiddle_Factor_cs_ram[3],Twiddle_Factor_cs_ram[2],Twiddle_Factor_cs_ram[1],Twiddle_Factor_cs_ram[0]});
 
 initial begin
        Twiddle_Factor_cs_ram[0] = 9'd1;
        Twiddle_Factor_cs_ram[1] = 9'd193;
        Twiddle_Factor_cs_ram[2] = 9'd241;
        Twiddle_Factor_cs_ram[3] = 9'd253;
 end

//////////////////////////////////////////////////////////////////


always @(*) begin 

    case (state)
      //  stage_1_bt_rd : begin
      //      Twiddle_Factor_cs[8:0] <= Twiddle_Factor_cs_ram[0];
      //      Twiddle_Factor_cs[17:9] <= Twiddle_Factor_cs_ram[0];
      //      Twiddle_Factor_cs[26:18] <= Twiddle_Factor_cs_ram[0];
      //      Twiddle_Factor_cs[35:27] <= Twiddle_Factor_cs_ram[0];
      //  end
        stage_2_mem_rd, stage_3_bt_rd : begin
            Twiddle_Factor_cs[8:0] <= Twiddle_Factor_cs_ram[0];
            Twiddle_Factor_cs[17:9] <= Twiddle_Factor_cs_ram[2];
            Twiddle_Factor_cs[26:18] <= Twiddle_Factor_cs_ram[0];
            Twiddle_Factor_cs[35:27] <= Twiddle_Factor_cs_ram[2];
        end
        stage_3_mem_rd, done_ntt_comp : begin
            Twiddle_Factor_cs[8:0] <= Twiddle_Factor_cs_ram[0];
            Twiddle_Factor_cs[17:9] <= Twiddle_Factor_cs_ram[0];
            Twiddle_Factor_cs[26:18] <= Twiddle_Factor_cs_ram[0];
            Twiddle_Factor_cs[35:27] <= Twiddle_Factor_cs_ram[0];
        end
        default: begin 
            Twiddle_Factor_cs[8:0] <= Twiddle_Factor_cs_ram[0];
            Twiddle_Factor_cs[17:9] <= Twiddle_Factor_cs_ram[1];
            Twiddle_Factor_cs[26:18] <= Twiddle_Factor_cs_ram[2];
            Twiddle_Factor_cs[35:27] <= Twiddle_Factor_cs_ram[3];
        end
        
    endcase 
end    

//////////////////////////////////////////////
//  wr_en_cs  intf_cs                       //
//    0        0          mem to butterfly  //
//    0        1          ntt output        //
//    1        0          butterfly to mem  //
//    1        1          ntt input         //
//////////////////////////////////////////////

always @(posedge clock or negedge reset)begin 
        if(!reset) begin
                // Ram  control veriable
                wr_en_cs <= 0;
                intf_cs <= 0;
                wr_addr_cs <= 0;
                // AGU cantrol veriables 
                start_agu_cs <= 0;
                Stride_cs <= 4;  
                
                Z <= 0;
                done_cs <=0;
                state <= idel;
        end 
        
        else begin 
                case (state)
                idel: begin 
                        if(NTT_start) begin
                                state <= data_incert;
                                intf_cs <= 1;
                                wr_en_cs <= 1;
                                start_agu_cs <= 1;
                        end
                end 
                data_incert: begin
                        wr_addr_cs <= wr_addr_cs + 1;
                        if(wr_addr_cs == 7) begin
                                state <= stage_1_bt_rd;
                                wr_en_cs <= 0;
                                intf_cs <= 0;
                                wr_addr_cs <= 0;
                                //start_agu_cs <= 1;
                        end
                        
                end
                stage_1_bt_rd: begin 
                        wr_en_cs <= 1;
                        Stride_cs <= 2;
                        state <= stage_1_mem_rd;
                end 
                
                stage_1_mem_rd: begin 
                        wr_en_cs <= 0;
                        //Stride_cs <= 2;
                        state <= stage_2_bt_rd;
                end 
                
                stage_2_bt_rd: begin 
                        wr_en_cs <= 1;
                        Stride_cs <= 1;
                        state <= stage_2_mem_rd;
                end 
                
                stage_2_mem_rd: begin 
                        wr_en_cs <= 0;
                        //Stride_cs <= 4;
                        state <= stage_3_bt_rd;
                end 
                
                stage_3_bt_rd: begin 
                        wr_en_cs <= 1;
                        state <= stage_3_mem_rd;
                end 
                stage_3_mem_rd: begin 
                        wr_en_cs <= 0;
                        state <= done_ntt_comp;
                        start_agu_cs <= 0;
                        intf_cs <=1;
                        //Stride_cs <= 4;
                end 
                done_ntt_comp :begin 
                        start_agu_cs <= 0;
                        intf_cs <=1;
                        Z <= 1;
                        state <= mod_inv_multi_rd;
                end
//////////////////////////////////////////////
//  wr_en_cs  intf_cs                       //
//    0        0          mem to butterfly  //
//    0        1          ntt output        //
//    1        0          butterfly to mem  //
//    1        1          ntt input         //
//////////////////////////////////////////////                
                
                
                mod_inv_multi_rd: begin
 	              	wr_addr_cs <= wr_addr_cs + 1;
                	wr_en_cs <= 0;
                        state <= mod_inv_multi_wr;
                end
                mod_inv_multi_wr: begin
 	              	wr_en_cs <= 1;
 	              	state <= mod_inv_multi_rd;
                        if(wr_addr_cs == 7) begin
                        	intf_cs <=1;
                        	wr_en_cs <= 0;
                        	Z <= 0;
                        	wr_addr_cs <= 0;
                                state <= read_memory;
                        end
                        
                end

                read_memory: begin 
                        wr_addr_cs <= wr_addr_cs + 1;
                        if(wr_addr_cs == 7) begin
                                done_cs <= 1;
                                state <= idel;
                        end
                end
                
                default :begin 
                        state <= idel;
                end     
                
                endcase
        end 
end
endmodule

