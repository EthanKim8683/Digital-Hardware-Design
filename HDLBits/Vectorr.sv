module top_module( 
    input [7:0] in,
    output [7:0] out
);
    // assign out = {in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]};
    
    // From the solution:
    // always @(*) begin
    //     // For loops are behavior (not structure, like routing wires or whatever), so they have to go inside an `always`
    //     // block. This isn't a compile-time thing, though, just to be clear
    //     for (int i=0; i<8; i++)	// int is a SystemVerilog type. Use integer for pure Verilog.
    //         out[i] = in[8-i-1];
    // end
    
    // Also from the solution:
    // My dad talks about codegen a lot in his old job and given that OCaml is mega strong at metaprogramming, I imagine
    // this generate stuff is good to know
    generate
        // It's kind of like C/C++ macros but a little fancier? So far the only substantial difference I've found is
        // `genvar`
        genvar i;
        for (i=0; i<8; i = i+1) begin: my_block_name
            assign out[i] = in[8-i-1];
        end
    endgenerate
endmodule

