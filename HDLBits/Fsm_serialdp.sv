module top_module (
    input clk,
    input in,
    input reset,  // Synchronous reset
    output [7:0] out_byte,
    output done
);  //
  reg [3:0] state, next_state;
  always @(*) begin
    if (state == 0 || state == 11) begin
      next_state = in == 0 ? 1 : 0;
    end else if (state == 10) begin
      next_state = in == 1 ? 11 : 12;
    end else if (state == 12) begin
      next_state = in == 1 ? 0 : 12;
    end else begin
      next_state = state + 1;
    end
  end

  always @(posedge clk) begin
    if (1 <= state && state < 9) begin
      out_byte[state-1] <= in;
    end
  end

  wire odd;
  parity tff (
      clk,
      state == 0 || state == 11,
      1 <= state && state < 10 ? in : 0,
      odd
  );

  always @(posedge clk) begin
    if (reset) begin
      state <= 0;
    end else begin
      state <= next_state;
    end
  end

  assign done = state == 11 && odd ? 1 : 0;
endmodule

