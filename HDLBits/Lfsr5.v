module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 5'h1
    output [4:0] q
); 
    always @(posedge clk) begin
        if (reset) begin
            q <= 5'h1;
        end else begin
            // Original solution:
            // q[0] <= q[1];
            // q[1] <= q[2];
            // q[2] <= q[3] ^ q[0];
            // q[3] <= q[4];
            // q[4] <= q[0];
            
            // If you're familiar with generating functions, you can imagine right shifting as dividing by x. But now a
            // problem emerges: What do we do with 1/x? Introduce some polynomial that doesn't itself contain a 1 that we
            // say equals to 1. We can substitute 1 for this polynomial and divide by x like we wanted to.
            //
            // What makes Galois LFSR visit all bitmasks is the choice of this polynomial. I think this has connections to
            // prime numbers and gcd and stuff based on what Gemini's told me, but I'm not too strong and that kind of math.
            // I'll come back to this later.
            
            q <= {q[0], q[4:1]} ^ {1'b0, 1'b0, q[0], 1'b0, 1'b0};
            
            // Also, the official solution uses a separate combinational always block to produce the next value of q. I
            // should try to do that in the future.
        end
    end
endmodule

