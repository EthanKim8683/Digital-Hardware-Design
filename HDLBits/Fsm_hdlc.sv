module top_module (
    input  clk,
    input  reset,  // Synchronous reset
    input  in,
    output disc,
    output flag,
    output err
);
  localparam int NONE = 0, DISC = 1, FLAG = 2, ERR = 3;
  reg [2:0] ones, next_ones;
  reg [1:0] state, next_state;
  always @(*) begin
    next_ones  = ones;
    next_state = state;
    if (in) begin
      if (ones == 6) begin
        next_ones  = 7;
        next_state = ERR;
      end else if (ones == 7) begin
        next_state = ERR;
      end else begin
        next_ones  = ones + 1;
        next_state = NONE;
      end
    end else begin
      next_ones = 0;
      if (ones == 5) begin
        next_state = DISC;
      end else if (ones == 6) begin
        next_state = FLAG;
      end else begin
        next_state = NONE;
      end
    end
  end

  always @(posedge clk) begin
    if (reset) begin
      ones  <= 0;
      state <= NONE;
    end else begin
      ones  <= next_ones;
      state <= next_state;
    end
  end

  assign disc = state == DISC;
  assign flag = state == FLAG;
  assign err  = state == ERR;
endmodule

