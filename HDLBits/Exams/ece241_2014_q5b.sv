module top_module (
    input  clk,
    input  areset,
    input  x,
    output z
);
  localparam int A = 0, B = 1;
  wire [1:0] state, next_state;
  assign next_state[A] = state[A] & ~x;
  assign next_state[B] = (state[A] & x) | (state[B] & ~x) | (state[B] & x);

  always @(posedge clk, posedge areset) begin
    if (areset) begin
      state <= 1 << A;
    end else begin
      state <= next_state;
    end
  end

  assign z = x ^ state[B];
endmodule

