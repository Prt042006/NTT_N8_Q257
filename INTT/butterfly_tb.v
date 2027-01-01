`include "Butterfly.v"

module test ;
  
  reg [8:0] A_t;
  reg [8:0] B_t;
  reg [8:0] W_t;
  wire [8:0] top_t;
  wire [8:0] btm_t;
    
    butterfly dut (
      .A(A_t),
      .B(B_t),
      .W(W_t),
      .top(top_t), 
      .btm(btm_t) );
  
   initial begin
      
  	A_t = 32;
        B_t = 249;
        W_t = 1;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
       
        A_t = 121;
        B_t = 120;
        W_t = 241;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
       
        A_t = 40;
        B_t = 249;
        W_t = 1;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
       
        A_t = 121;
        B_t = 120;
        W_t = 241;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
  	A_t = 24;
        B_t = 241;
        W_t = 1;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
       
        A_t = 40;
        B_t = 241;
        W_t = 1;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
       
        A_t = 32;
        B_t = 241;
        W_t = 1;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
       
        A_t = 48;
        B_t = 241;
        W_t = 1;
        #30;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       
             $display ("###################################################");

        
    
    #50
    $finish;
  end
  
endmodule



