module top_module (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] sum
);
  // wire c1, c2;
  // add16 add1(a[15:0], b[15:0], 1'b0, sum[15:0], c1), add2(a[31:16], b[31:16], c1, sum[31:16], c2);

  // I looked it up and we can also leave output ports unconnected:
  // The compiler might complain, though, so it might be preferable to leave it as an empty named argument
  wire c;
  add16
      add1 (
          a[15:0],
          b[15:0],
          1'b0,
          sum[15:0],
          c
      ),
      add2 (
          a[31:16],
          b[31:16],
          c,
          sum[31:16]
      );
endmodule

