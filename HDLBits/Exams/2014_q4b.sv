module top_module (
    input  [3:0] SW,
    input  [3:0] KEY,
    output [3:0] LEDR
);  //
    // E is right shift enable
    // w is what to shift in
    // L is load enable
    // R is what to load
    // loading takes precedence over shifting
  MUXDFF muxdffs[4] (
      KEY[0],
      KEY[1],
      {KEY[3], LEDR[3:1]},
      KEY[2],
      SW,
      LEDR
  );
endmodule

module MUXDFF (
    input  clk,
    input  E,
    input  w,
    input  L,
    input  R,
    output Q
);
  always @(posedge clk) begin
    if (L) begin
      Q <= R;
    end else if (E) begin
      Q <= w;
    end
  end
endmodule

