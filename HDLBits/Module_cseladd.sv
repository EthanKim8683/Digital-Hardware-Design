module top_module (
    input  [31:0] a,
    input  [31:0] b,
    // output reg [31:0] sum
    output [31:0] sum
);
  wire c;
  wire [31:16] sum2, sum3;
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
          1'b0,
          sum2,
      ),
      add3 (
          a[31:16],
          b[31:16],
          1'b1,
          sum3,
      );

  // Original code:
  // always @(*) begin
  //     if (c == 0) begin
  //         sum[31:16] = sum2;
  //     end else begin
  //         sum[31:16] = sum3;
  //     end
  // end

  // Gemini says ternaries are allowed in structural code:
  assign sum[31:16] = c == 1'b0 ? sum2 : sum3;
endmodule

