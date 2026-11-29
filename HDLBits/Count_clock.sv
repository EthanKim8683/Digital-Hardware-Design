module top_module (
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss
);
  wire [5:1] c;
  wire [3:0] h;
  counter #(4, 0, 9) cnt1 (
      clk,
      reset,
      ena,
      ss[3:0],
      c[1]
  );
  counter #(4, 0, 5) cnt2 (
      clk,
      reset,
      c[1],
      ss[7:4],
      c[2]
  );
  counter #(4, 0, 9) cnt3 (
      clk,
      reset,
      c[2],
      mm[3:0],
      c[3]
  );
  counter #(4, 0, 5) cnt4 (
      clk,
      reset,
      c[3],
      mm[7:4],
      c[4]
  );
  counter #(4, 0, 11) cnt5 (
      clk,
      reset,
      c[4],
      h,
      c[5]
  );
  counter #(1, 0, 1) cnt6 (
      clk,
      reset,
      c[5],
      pm
  );
  assign hh[3:0] = h == 0 ? 2 : h >= 10 ? h - 10 : h;
  assign hh[7:4] = h == 0 ? 1 : h >= 10;
endmodule

module counter #(
    parameter int WIDTH,
    parameter int MIN,
    parameter int MAX
) (
    input clk,
    input rst,
    input en,
    output [WIDTH-1:0] q,
    output c
);
  always @(posedge clk) begin
    if (rst) begin
      q <= MIN;
    end else if (en) begin
      q <= q == MAX ? MIN : q + 1;
    end
  end
  assign c = en && q == MAX;
endmodule
