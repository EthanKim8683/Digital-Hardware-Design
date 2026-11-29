module top_module (
    input clk,
    input resetn,  // active-low synchronous reset
    input [3:1] r,  // request
    output [3:1] g  // grant
);
  localparam A = 0, B = 1, C = 2, D = 3;
  reg [1:0] state, next_state;
  always @(*) begin
    case (state)
      A:
      casez (r)
        3'b000: next_state = A;
        3'b100: next_state = D;
        3'bz10: next_state = C;
        3'bzz1: next_state = B;
      endcase
      B:
      casez (r)
        3'bzz0: next_state = A;
        3'bzz1: next_state = B;
      endcase
      C:
      casez (r)
        3'bz0z: next_state = A;
        3'bz1z: next_state = C;
      endcase
      D:
      casez (r)
        3'b0zz: next_state = A;
        3'b1zz: next_state = D;
      endcase
    endcase
  end

  always @(posedge clk) begin
    if (!resetn) begin
      state <= A;
    end else begin
      state <= next_state;
    end
  end

  assign g = {state == D, state == C, state == B};
endmodule

