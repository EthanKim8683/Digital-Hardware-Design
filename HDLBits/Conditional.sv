module top_module (
    input  [7:0] a,
    b,
    c,
    d,
    output [7:0] min
);  //
  wire [7:0] e, f;
  min2
      m1 (
          a,
          b,
          e
      ),
      m2 (
          c,
          d,
          f
      ),
      m3 (
          e,
          f,
          min
      );
endmodule

module min2 (
    input  [7:0] a,
    b,
    output [7:0] min
);
  assign min = a < b ? a : b;
endmodule
