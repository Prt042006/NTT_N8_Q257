
/////////////////////////////////////
//                                 //
//      input from B x W           //
//                                 //
/////////////////////////////////////


module Barrett_reminder (
  input [16:0] x, 
  output reg [8:0] r);
  
  reg [26:0] x_mu;
  reg [8:0] q_bar;
  reg [8:0] r_temp;
   
  // N =8
  // k = 9
  // mod = 257
  
  always @(*) begin 
    x_mu = ({10'b0, x} << 10) - ({10'b0, x} << 2);
     
    q_bar = x_mu>>18;
    
    r_temp = x - (({8'b0,q_bar}<<8) + {8'b0, q_bar});
    
    if (r_temp >= 17'd257)
      r = r_temp - 17'd257;
    else
      r = r_temp;
  end
  
  endmodule 