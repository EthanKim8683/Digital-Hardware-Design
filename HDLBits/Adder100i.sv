module top_module (
    input [99:0] a,
    b,
    input cin,
    output [99:0] cout,
    output [99:0] sum
);
  // I know I just said I'd start using `always` instead of generate, but I wanted to use submodules here and that
  // simply wouldn't be possible with `always`.
  // generate
  //     add add0(a[0], b[0], cin, cout[0], sum[0]);
  //     genvar i;
  //     for (i = 1; i < 100; i = i + 1) begin : add_rest
  //         add addi(a[i], b[i], cout[i - 1], cout[i], sum[i]);
  //     end
  // endgenerate

  // The hint mentioned something called an "instance array", so I looked it up and it's actually pretty convenient:
  wire [100:0] cinv;
  assign cinv[0] = cin;
  add adds[99:0] (
      a,
      b,
      cinv[99:0],
      cinv[100:1],
      sum
  );
  assign cout = cinv[100:1];
endmodule

module add (
    input  a,
    b,
    cin,
    output cout,
    sum
);
  assign cout = (a & b) | (a & cin) | (b & cin);
  assign sum  = a ^ b ^ cin;
endmodule
