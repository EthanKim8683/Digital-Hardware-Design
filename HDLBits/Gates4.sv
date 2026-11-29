module top_module( 
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);
    // My original code:
    // assign out_and = !(~in);
    // assign out_or = !(!in);
    // assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];
    
    // Quick Google search:
    assign out_and = &in;
    assign out_or = |in;
    assign out_xor = ^in;
endmodule

