// synthesis verilog_input_version verilog_2001
module top_module(
    input a,
    input b,
    input sel_b1,
    input sel_b2,
    output wire out_assign,
    output reg out_always   ); 
    wire sel = sel_b1 & sel_b2;
    assign out_assign = (~sel & a) | (sel & b);
    
    always @(*) begin
        if ((sel_b1 & sel_b2) == 1'b0) begin
            out_always = a;
        end else begin
            out_always = b;
        end
    end
endmodule

