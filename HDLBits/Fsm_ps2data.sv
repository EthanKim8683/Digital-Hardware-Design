module top_module (
    input clk,
    input [7:0] in,
    input reset,  // Synchronous reset
    output [23:0] out_bytes,
    output done
);  //

  // State transition logic (combinational)
  reg [2:0] seen, next_seen;
  always @(*) begin
    if (seen == 0 || seen == 3) begin
      if (in[3]) begin
        next_seen = 1;
      end else begin
        next_seen = 0;
      end
    end else begin
      next_seen = seen + 1;
    end
  end

  // I handle copying separately from the state machine, kind of like if it were a side-effect of the state machine,
  // rather than part of it
  always @(posedge clk) begin
    case (seen)
      0: out_bytes[23:16] <= in;
      1: out_bytes[15:8] <= in;
      2: out_bytes[7:0] <= in;
      3: out_bytes[23:16] <= in;
    endcase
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

