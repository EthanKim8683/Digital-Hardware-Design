module top_module (
    input clk,
    input in,
    input reset,  // Synchronous reset
    output [7:0] out_byte,
    output done
);  //
  reg [3:0] state, next_state;
  always @(*) begin
    if (state == 0 || state == 10) begin
      next_state = in == 0 ? 1 : 0;
    end else if (state == 9) begin
      next_state = in == 1 ? 10 : 11;
    end else if (state == 11) begin
      next_state = in == 1 ? 0 : 11;
    end else begin
      next_state = state + 1;
    end
  end

  always @(posedge clk) begin
    if (1 <= state && state < 9) begin
      out_byte[state-1] <= in;
    end
  end

  always @(posedge clk) begin
    if (reset) begin
      state <= 0;
    end else begin
      state <= next_state;
    end
  end

  assign done = state == 10 ? 1 : 0;
endmodule

