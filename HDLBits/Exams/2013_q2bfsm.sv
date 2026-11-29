module top_module (
    input  clk,
    input  resetn,  // active-low synchronous reset
    input  x,
    input  y,
    output f,
    output g
);
  localparam int A = 0, F = 1, S0 = 2, S1 = 3, S2 = 4, Y0 = 5, Y1 = 6, G0 = 7, G1 = 8;
  wire [3:0] state, next_state;
  always @(*) begin
    next_state = state;
    case (state)
      A:  next_state = F;
      F:  next_state = S0;
      S0: next_state = x ? S1 : S0;
      S1: next_state = x ? S1 : S2;
      S2: next_state = x ? Y0 : S0;
      Y0: next_state = y ? G1 : Y1;
      Y1: next_state = y ? G1 : G0;
    endcase
  end

  always @(posedge clk) begin
    if (!resetn) begin
      state <= A;
    end else begin
      state <= next_state;
    end
  end

  assign f = state == F;
  assign g = state == Y0 || state == Y1 || state == G1;
endmodule

