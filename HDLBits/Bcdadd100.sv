module top_module (
    input [399:0] a,
    b,
    input cin,
    output cout,
    output [399:0] sum
);
  // Instance arrays worked really well last exercise so I'm trying it again:
  wire [100:0] cinv;
  assign cinv[0] = cin;
  bcd_fadd adds[99:0] (
      a,
      b,
      cinv[99:0],
      cinv[100:1],
      sum
  );
  assign cout = cinv[100];
endmodule

