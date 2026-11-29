module top_module (
    input clk,
    input areset,  // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    output walk_left,
    output walk_right,
    output aaah
);
  reg falling, next_falling;
  always @(*) begin
    next_falling = !ground;
  end

  localparam LEFT = 0, RIGHT = 1;
  reg dir, next_dir;
  always @(*) begin
    if (falling || !ground) begin
      next_dir = dir;
    end else begin
      case ({
        bump_left, bump_right
      })
        2'b00: next_dir = dir;
        2'b01: next_dir = LEFT;
        2'b10: next_dir = RIGHT;
        2'b11: next_dir = dir == LEFT ? RIGHT : LEFT;
      endcase
    end
  end

  always @(posedge clk, posedge areset) begin
    if (areset) begin
      falling <= 0;
      dir <= LEFT;
    end else begin
      falling <= next_falling;
      dir <= next_dir;
    end
  end

  assign walk_left = !falling && dir == LEFT ? 1 : 0;
  assign walk_right = !falling && dir == RIGHT ? 1 : 0;
  assign aaah = falling ? 1 : 0;
endmodule

