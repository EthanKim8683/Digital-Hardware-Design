module top_module (
    input  clk,
    input  aresetn,  // Asynchronous active-low reset
    input  x,
    output z
);
  localparam S1 = 0, S2 = 1, S3 = 2;
  reg [1:0] state, next_state;
  always @(*) begin
    case (state)
      S1: next_state = x == 1 ? S2 : S1;
      S2: next_state = x == 0 ? S3 : S2;
      S3: next_state = x == 1 ? S2 : S1;
    endcase
  end

  always @(posedge clk, negedge aresetn) begin
    if (!aresetn) begin
      state <= S1;
    end else begin
      state <= next_state;
    end
  end

  assign z = state == S3 && x == 1;
endmodule

