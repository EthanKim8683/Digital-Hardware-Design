module top_module (
    input clk,
    input areset,   // active high asynchronous reset
    input [7:0] d,
    output [7:0] q
);
    // Apparently we can use a comma rather than `or` here
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            q <= 0;
        end else begin
            q <= d;
        end
    end
endmodule

