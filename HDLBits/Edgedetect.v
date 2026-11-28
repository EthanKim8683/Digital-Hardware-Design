module top_module (
    input clk,
    input [7:0] in,
    output [7:0] pedge
);
    wire [7:0] pin;
    // Apparently this is unnecessary because FPGAs initialize flip-flops to 0
    initial begin
        pin = 0;
    end
    always @(posedge clk) begin
        pedge <= ~pin & in;
        pin <= in;
    end
endmodule

