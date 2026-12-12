`include "Barrett_reduction.v"
`include "Barrett_reduction_as.v"

module butterfly (
  input [8:0] A,B,
  input [8:0] W,
  output[8:0] top, 
  output[8:0] btm );
  
  wire [16:0] t0;
  wire [8:0] T;
  wire [9:0] t1;
  //wire [9:0] t2;
  
  assign t0 = W * B;
  Barrett_reminder T0 (.x(t0), .r(T));

  assign t1 = A + T;
  Barrett_reminder_as Top0 (.x(t1), .r(top));

  
  //assign t2 = (A>=T) ? A - T : A - T + 9'd257;
  assign btm = (A>=T) ? A - T : A - T + 9'd257;
  //barrett_reminder_as Btm0 (.x(t2), .r(btm));
  
  
endmodule
    
    
