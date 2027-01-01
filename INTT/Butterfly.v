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

  assign t1 = A + B;
  Barrett_reminder_as Top0 (.x(t1), .r(top));
    
  assign t0 = (257 + A - B)*W;
  Barrett_reminder T0 (.x(t0), .r(btm));

endmodule
    
    
