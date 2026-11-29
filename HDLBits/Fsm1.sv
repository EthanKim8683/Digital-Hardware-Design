module top_module (
    input  clk,
    input  areset,  // Asynchronous reset to state B
    input  in,
    output out
);  //  

  parameter A = 0, B = 1;
  reg state, next_state;

  always @(*) begin  // This is a combinational always block
    // State transition logic
    case (state)
      A: next_state = in == 0 ? B : A;
      B: next_state = in == 0 ? A : B;
    endcase
  end

  always @(posedge clk, posedge areset) begin  // This is a sequential always block
    // State flip-flops with asynchronous reset
    if (areset) begin
      state <= B;
    end else begin
      state <= next_state;
    end
  end

  // Output logic
  // assign out = (state == ...);
  assign out = state;

  // It's nice that they added comments to describe the structure of a FSM. I'm going to remember it's:
  // 1. Combinatorial always block for next state
  // 2. Sequential always block for transitions
  // 3. Output logic to turn internal state to output
endmodule

