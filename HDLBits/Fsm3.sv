module top_module (
    input  clk,
    input  in,
    input  areset,
    output out
);  //

  // State transition logic
  localparam int A = 0, B = 1, C = 2, D = 3;
  wire [3:0] state, next_state;
  assign next_state[A] = (state[A] & ~in) | (state[C] & ~in);
  assign next_state[B] = (state[A] & in) | (state[B] & in) | (state[D] & in);
  assign next_state[C] = (state[B] & ~in) | (state[D] & ~in);
  assign next_state[D] = (state[C] & in);

  // State flip-flops with asynchronous reset
  always @(posedge clk, posedge areset) begin
    if (areset) begin
      state <= 1 << A;
    end else begin
      state <= next_state;
    end
  end

  // Output logic
  assign out = state[D] ? 1 : 0;
endmodule

