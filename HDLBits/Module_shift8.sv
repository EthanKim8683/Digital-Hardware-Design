module top_module (
    input clk,
    input [7:0] d,
    input [1:0] sel,
    // output [7:0] q 
    output reg [7:0] q  // `reg` is just a thing that holds a value until you change it
);
  wire [7:0] w1, w2, w3;
  my_dff8
      dff1 (
          clk,
          d,
          w1
      ),
      dff2 (
          clk,
          w1,
          w2
      ),
      dff3 (
          clk,
          w2,
          w3
      );

  // My original code:
  // assign q = ({8{!sel}} & d) | ({8{!sel[1] && sel[0]}} & w1) | ({8{sel[1] && !sel[0]}} & w2) | ({8{!(~sel)}} & w3);

  // Official solution:
  always @(*) begin
    // We can only update `reg`s inside procedural blocks like this. There are two ways to update `regs` (=, <=), but
    // I think we'll get into them later in this tutorial
    case (sel)
      2'h0: q = d;
      2'h1: q = w1;
      2'h2: q = w2;
      2'h3: q = w3;
    endcase
  end
endmodule

