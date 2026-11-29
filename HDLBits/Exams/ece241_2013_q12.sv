module top_module (
    input  clk,
    input  enable,
    input  S,
    input  A,
    B,
    C,
    output Z
);
  wire [7:0] q;
  my_dff dffs[8] (
      clk,
      enable,
      {q[6:0], S},
      q
  );
  assign Z = q[{A, B, C}];
endmodule

// It asked for 8 D-type flip-flops, so I shall deliver
module my_dff (
    input  clk,
    input  en,
    input  d,
    output q
);
  always @(posedge clk) begin
    if (en) begin
      q <= d;
    end
  end
endmodule
