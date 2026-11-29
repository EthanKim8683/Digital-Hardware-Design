module top_module (
    input clk,
    input [7:0] in,
    input reset,  // Synchronous reset
    output done
);  //

  // State transition logic (combinational)
  reg [2:0] seen, next_seen;
  always @(*) begin
    next_seen = seen == 0 || seen == 3 ? in[3] ? 1 : 0 : seen + 1;
  end

  // State flip-flops (sequential)
  always @(posedge clk) begin
    if (reset) begin
      seen <= 0;
    end else begin
      seen <= next_seen;
    end
  end

  // Output logic
  assign done = seen == 3;
endmodule

