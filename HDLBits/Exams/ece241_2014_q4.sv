module top_module (
    input  clk,
    input  x,
    output z
);
  wire q1, q2, q2_n, q3, q3_n;
  my_dff
      ff1 (
          .clk(clk),
          .d  (x ^ q1),
          .q  (q1),
          .q_n()
      ),
      ff2 (
          .clk(clk),
          .d  (x & q2_n),
          .q  (q2),
          .q_n(q2_n)
      ),
      ff3 (
          .clk(clk),
          .d  (x | q3_n),
          .q  (q3),
          .q_n(q3_n)
      );
  assign z = ~(q1 | q2 | q3);
endmodule

module my_dff (
    input clk,
    input d,
    output reg q,
    output reg q_n
);
  initial begin
    q   = 0;
    q_n = 1;
  end
  always @(posedge clk) begin
    q   <= d;
    q_n <= ~d;
  end
endmodule
