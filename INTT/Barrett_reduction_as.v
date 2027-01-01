/////////////////////////////////////
//                                 //
//      input from A +- T          //
//                                 //
/////////////////////////////////////

module Barrett_reminder_as (
    input  [9:0] x,
    output reg  [8:0] r
);

    always @(*) begin
        if (x >= 9'd257)
            r = x - 9'd257;
        else
            r = x;
    end

endmodule