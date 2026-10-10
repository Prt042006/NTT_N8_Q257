`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.10.2026 15:15:33
// Design Name: 
// Module Name: butterfly_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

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
   
  		A_t = 1;
        B_t = 5;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 3;
        B_t = 7;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 2;
        B_t = 6;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 4;
        B_t = 8;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
             $display ("###################################################");

        A_t = 6;
        B_t = 10;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 253;
        B_t = 253;
        W_t = 16;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 8;
        B_t = 12;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 253;
        B_t = 253;
        W_t = 16;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
                    $display ("###################################################");

        A_t = 16;
        B_t = 20;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 189;
        B_t = 189;
        W_t = 4;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 253;
        B_t = 253;
        W_t = 16;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 60;
        B_t = 60;
        W_t = 64;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
                 $display ("###################################################");

    
    #50
    $finish;
  end
  
endmodule



`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.10.2026 15:15:33
// Design Name: 
// Module Name: butterfly_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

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
   
  		A_t = 1;
        B_t = 5;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 3;
        B_t = 7;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 2;
        B_t = 6;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 4;
        B_t = 8;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
             $display ("###################################################");

        A_t = 6;
        B_t = 10;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 253;
        B_t = 253;
        W_t = 16;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 8;
        B_t = 12;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 253;
        B_t = 253;
        W_t = 16;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
                    $display ("###################################################");

        A_t = 16;
        B_t = 20;
        W_t = 1;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 189;
        B_t = 189;
        W_t = 4;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 253;
        B_t = 253;
        W_t = 16;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
       #30;
       
        A_t = 60;
        B_t = 60;
        W_t = 64;
      $display ("A = %d , b= %d, W= %d, top= %d , Btm= %d ", A_t,B_t,W_t , top_t, btm_t );
                 $display ("###################################################");

    
    #50
    $finish;
  end
  
endmodule



