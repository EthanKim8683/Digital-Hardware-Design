// Note the Verilog-1995 module declaration syntax here:
module top_module (
    clk,
    reset,
    in,
    out
);
  input clk;
  input reset;  // Synchronous reset to state B
  input in;
  output out;  //  
  reg out;

  // Fill in state name declarations
  localparam int A = 0, B = 1;

  reg present_state, next_state;

  always @(posedge clk) begin
    if (reset) begin
      // Fill in reset logic
      present_state = B;
      out <= 1;
    end else begin
      case (present_state)
        // Fill in state transition logic
        A: next_state = in == 0 ? B : A;
        B: next_state = in == 0 ? A : B;
      endcase

      // State flip-flops
      present_state = next_state;

      case (present_state)
        // Fill in output logic
        A: out <= 0;
        B: out <= 1;
      endcase
    end
  end

  // Not sure why they used a blocking assignment in the existing code... but I worked around it. I guess it's fine
  // because the logic wouldn't affect anything else?
endmodule

