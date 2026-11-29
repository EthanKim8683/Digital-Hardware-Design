module top_module (
    input [3:1] y,
    input w,
    output Y2
);
  //    w
  //   0 1
  // A B A
  // B C D
  // C E D
  // D F A
  // E E D
  // F C D
  //        w
  //      0   1
  // 000 001 000
  // 001 010 011
  // 010 100 011
  // 011 101 000
  // 100 100 011
  // 101 010 011
  assign Y2 = w ? (y[1] ^ y[2]) | y[3] : y[1] & ~y[2];
endmodule

