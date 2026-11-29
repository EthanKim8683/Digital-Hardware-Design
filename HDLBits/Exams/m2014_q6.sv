module top_module (
    input  clk,
    input  reset,  // synchronous reset
    input  w,
    output z
);
  localparam A = 0, B = 1, C = 2, D = 3, E = 4, F = 5;
  reg [5:0] state, next_state;
  always @(*) begin
    next_state[A] = w & (state[A] | state[D]);
    next_state[B] = ~w & state[A];
    next_state[C] = ~w & (state[B] | state[F]);
    next_state[D] = w & (state[B] | state[C] | state[E] | state[F]);
    next_state[E] = ~w & (state[C] | state[E]);
    next_state[F] = ~w & state[D];
  end

  always @(posedge clk) begin
    if (reset) begin
      state <= 1 << A;
    end else begin
      state <= next_state;
    end
  end

  assign z = state[E] | state[F];
endmodule

