module top_module (
    input  clk,
    input  areset,
    input  x,
    output z
);
  reg c, next_c, next_z;
  always @(*) begin
    next_c = (~x) & c;
    next_z = (~x) ^ c;
  end

  always @(posedge clk, posedge areset) begin
    if (areset) begin
      c <= 1;
      z <= 0;
    end else begin
      c <= next_c;
      z <= next_z;
    end
  end
endmodule

