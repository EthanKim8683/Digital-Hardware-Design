module top_module (
    input clk,
    input d,
    output q
);
    // The way my solution works is to have two versions of `q`: one for when the clock is high, and one for when it's low
    wire q1, q2;
    always @(posedge clk) begin
        q1 <= d;
    end
    always @(negedge clk) begin
        q2 <= d;
    end
    // ...which we combine with a mux at the end
    assign q = clk ? q1 : q2;
    
    // The sample solution does something really smart, which is that it maintains two variables and "error corrects" them
    // whenever an edge is detected. The variables basically account for each other's errors and combine to the correct
    // value
endmodule

