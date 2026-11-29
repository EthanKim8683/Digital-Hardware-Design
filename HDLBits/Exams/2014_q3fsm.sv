module top_module (
    input  clk,
    input  reset,  // Synchronous reset
    input  s,
    input  w,
    output z
);
  reg [1:0] step, next_step;
  reg [1:0] cnt, next_cnt;
  always @(*) begin
    if (step == 0) begin
      // Kind of a hack but step = 3 (the end of the current chunk) is the equivalent to step = 0 (the beginning of
      // the next chunk), so technically this, combined with cnt = 0, is a completely valid way to start an empty
      // chunk
      next_step = s == 1 ? 3 : 0;
      next_cnt  = 0;
    end else begin
      next_step = step == 3 ? 1 : step + 1;
      next_cnt  = step == 3 ? w : cnt + w;
    end
  end

  always @(posedge clk) begin
    if (reset) begin
      step <= 0;
      cnt  <= 0;
    end else begin
      step <= next_step;
      cnt  <= next_cnt;
    end
  end

  assign z = step == 3 && cnt == 2;
endmodule

