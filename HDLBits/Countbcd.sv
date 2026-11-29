module top_module (
    input clk,
    input reset,  // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q
);
  assign ena[1] = q[3:0] == 9;
  assign ena[2] = ena[1] && q[7:4] == 9;
  assign ena[3] = ena[2] && q[11:8] == 9;
  bcdcnt
      cnt1 (
          clk,
          reset,
          1,
          q[3:0]
      ),
      cnt2 (
          clk,
          reset,
          ena[1],
          q[7:4]
      ),
      cnt3 (
          clk,
          reset,
          ena[2],
          q[11:8]
      ),
      cnt4 (
          clk,
          reset,
          ena[3],
          q[15:12]
      );
endmodule

module bcdcnt (
    input clk,
    input reset,
    input en,
    output [3:0] q
);
  always @(posedge clk) begin
    if (reset) begin
      q <= 0;
    end else if (en) begin
      q <= q == 9 ? 0 : q + 1;
    end
  end
endmodule
