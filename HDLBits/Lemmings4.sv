module top_module (
    input clk,
    input areset,  // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging
);
  localparam WALK = 2'b00, FALL = 2'b01, DIG = 2'b10, DEAD = 2'b11;
  reg [1:0] action, next_action;
  localparam LEFT = 1'b0, RIGHT = 1'b1;
  reg dir, next_dir;
  reg [4:0] fall, next_fall;
  always @(*) begin
    next_action = action;
    next_dir = dir;
    next_fall = 0;
    casez ({
      action, dir, bump_left, bump_right, ground, dig
    })
      {WALK, LEFT, 4'b1z10} : next_dir = RIGHT;
      {WALK, RIGHT, 4'bz110} : next_dir = LEFT;
      {WALK, 5'bzzz0z} : next_action = FALL;
      {WALK, 5'bzzz11} : next_action = DIG;
      {FALL, 5'bzzz0z} : next_fall = fall >= 20 ? fall : fall + 1;
      {FALL, 5'bzzz1z} : next_action = fall >= 20 ? DEAD : WALK;
      {DIG, 5'bzzz0z} : next_action = FALL;
    endcase
  end

  always @(posedge clk, posedge areset) begin
    if (areset) begin
      action <= WALK;
      dir <= LEFT;
      fall <= 0;
    end else begin
      action <= next_action;
      dir <= next_dir;
      fall <= next_fall;
    end
  end

  assign walk_left = action == WALK && dir == LEFT ? 1 : 0;
  assign walk_right = action == WALK && dir == RIGHT ? 1 : 0;
  assign aaah = action == FALL ? 1 : 0;
  assign digging = action == DIG ? 1 : 0;
endmodule

