                   
module test ;
  reg [16:0] x_t;
  wire[8:0] r_t;
  reg [8:0] rep;
  integer i;
  
  Barrett_reminder dut (
    .x(x_t),
    .r(r_t));
  
  initial begin 
    for(i=0;i<=100;i++)
      begin
      	x_t = $random();
   	  	rep = x_t % 257;
      	#20;
        if (rep==r_t) begin
          $display("x= %d , r= %d, r_exp=  ", x_t, r_t,rep);
          $display("PASSsssssssssssssssssssssssssssssssssssssssssss");
        end
        else 
          $display("failllllllllllllllllllllllllllllllllllllllllllllll");
      end
    #20;
    $finish;
  end
endmodule
