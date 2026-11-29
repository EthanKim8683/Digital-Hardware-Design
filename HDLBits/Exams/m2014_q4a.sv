module top_module (
    input d, 
    input ena,
    output q);
    always @(*) begin
        if (ena) begin
            // It's important to use non-blocking assignment here so that other usages of `q` within the same clock cycle
            // aren't interfered with
            q <= d;
        end
    end
endmodule

