module priority_encoder #(
    int SIZE,
    int ADDR_SIZE = SIZE == 1 ? 1 : $clog2(SIZE)
) (
    input logic [SIZE-1:0] in,
    output logic [ADDR_SIZE-1:0] out,
    output logic valid
);
  always_comb begin
    out   = ADDR_SIZE'(0);
    valid = 0;
    for (int i = SIZE - 1; i >= 0; i--) begin
      if (in[i]) begin
        out   = ADDR_SIZE'(i);
        valid = 1;
      end
    end
  end
endmodule
