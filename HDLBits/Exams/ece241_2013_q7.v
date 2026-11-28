module top_module (
    input clk,
    input j,
    input k,
    output Q); 
    always @(posedge clk) begin
        Q <= j ^ (~(j ^ k) & Q);
    end
endmodule

