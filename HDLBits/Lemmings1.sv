module top_module (
    input clk,
    input areset,  // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    output walk_left,
    output walk_right
);  //  

  // parameter LEFT=0, RIGHT=1, ...
  localparam int LEFT = 0, RIGHT = 1;
  reg state, next_state;

  always @(*) begin
    // State transition logic
    case ({
      bump_left, bump_right
    })
      2'b00: next_state = state;
      2'b01: next_state = LEFT;
      2'b10: next_state = RIGHT;
      2'b11: next_state = ~state;
    endcase
  end

  always @(posedge clk, posedge areset) begin
    // State flip-flops with asynchronous reset
    if (areset) begin
      state <= LEFT;
    end else begin
      state <= next_state;
    end
  end

  // Output logic
  // assign walk_left = (state == ...);
  // assign walk_right = (state == ...);
  assign walk_left  = state == LEFT ? 1 : 0;
  assign walk_right = state == RIGHT ? 1 : 0;
endmodule

