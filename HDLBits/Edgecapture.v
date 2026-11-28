module top_module (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);
    wire [31:0] pin;
    always @(posedge clk) begin
        if (reset) begin
            out <= 0;
        end else begin
        	out <= out | (pin & ~in);
        end
        pin <= in;
    end
endmodule

