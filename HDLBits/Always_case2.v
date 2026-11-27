// synthesis verilog_input_version verilog_2001
module top_module (
    input [3:0] in,
    output [1:0] pos  );
    wire in_accum [0:4];
    wire [1:0] pos_accum [0:4];
    assign in_accum[0] = 1'b1;
    assign pos_accum[0] = {2{1'b0}};
    generate
        genvar i;
        for (i = 0; i < 4; i = i + 1) begin : accum
            assign in_accum[i + 1] = in_accum[i] & ~in[i];
            assign pos_accum[i + 1] = pos_accum[i] | ({2{in_accum[i] & in[i]}} & i);
        end
    endgenerate
    assign pos = pos_accum[4];
    
    // I think I came up with a pretty neat way to use `generate` for this, but I think a key property of case that I
    // would've otherwise learned from this exercise is that the first case that is satisfied is the case that executes
endmodule

