module top_module( 
    input [99:0] in,
    output [99:0] out
);
    // generate
    //     genvar i;
    //     for (i = 0; i < 100; i = i + 1) begin : rev
    //         assign out[100 - 1 - i] = in[i];
    //     end
    // endgenerate
    
    // The actual solution turned out into a `reg` and also used `$bits(out)` to avoid hardcoding the 100 bits constant.
    // It works for generate too:
    generate
        genvar i;
        for (i = 0; i < $bits(in); i = i + 1) begin : rev
            assign out[$bits(in) - 1 - i] = in[i];
        end
    endgenerate
    
    // Additionally, I asked Gemini and it said that I should generally prefer `always` over `generate` so I'm going to
    // do that for future exercises.
endmodule

