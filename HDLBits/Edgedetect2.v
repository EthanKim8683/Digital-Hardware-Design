module top_module (
    input clk,
    input [7:0] in,
    output [7:0] anyedge
);
    wire [7:0] pin;
    always @(posedge clk) begin
        anyedge <= pin ^ in;
        pin <= in;
    end
endmodule

