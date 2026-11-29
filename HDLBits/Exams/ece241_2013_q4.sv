module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output reg dfr
);
  // Original code:
  // reg [1:0] level, next_level, prev_level;
  // always @(*) begin
  //     next_level = 0;
  //     for (int i = 1; i <= 3; i++) begin
  //         if (s[i]) begin
  //             next_level = i;
  //         end
  //     end
  // end
  // 
  // always @(posedge clk) begin
  //     if (reset) begin
  //         prev_level <= 1;
  //         level <= 0;
  //     end else begin
  //         prev_level <= level == next_level ? prev_level : level;
  //         level <= next_level;
  //     end
  // end
  // 
  // assign fr3 = level <= 0;
  // assign fr2 = level <= 1;
  // assign fr1 = level <= 2;
  // assign dfr = prev_level > level;

  // After reading the solution, I realized I should be exercising state machines. I use two state machines: one for level
  // and one for change in level.

  reg [3:0] level, next_level;
  always @(*) begin
    next_level = 0;
    for (int i = 1; i <= 3; i++) begin
      if (s[i]) begin
        next_level = i;
      end
    end
  end

  reg lt, next_lt;
  always @(*) begin
    if (next_level != level) begin
      next_lt = next_level < level;
    end else begin
      next_lt = lt;
    end
  end

  always @(posedge clk) begin
    if (reset) begin
      level <= 0;
      lt <= 1;
    end else begin
      level <= next_level;
      lt <= next_lt;
    end
  end

  assign fr3 = level <= 0;
  assign fr2 = level <= 1;
  assign fr1 = level <= 2;
  assign dfr = lt;
endmodule

