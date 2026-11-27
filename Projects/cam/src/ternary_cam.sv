module ternary_cam #(
    int SIZE,
    int DATA_SIZE,
    int ADDR_SIZE = $clog2(SIZE)
) (
    input logic clk,
    input logic rst_n,
    input logic rd_en,
    input logic [DATA_SIZE-1:0] rd_data,
    output logic [ADDR_SIZE-1:0] rd_addr,
    output logic rd_valid,
    input logic wr_en,
    input logic [ADDR_SIZE-1:0] wr_addr,
    input logic [DATA_SIZE-1:0] wr_data,
    input logic [DATA_SIZE-1:0] wr_mask,
    input logic wr_valid
);
  logic [SIZE-1:0] valid;
  logic [DATA_SIZE-1:0] data[SIZE];
  logic [DATA_SIZE-1:0] mask[SIZE];

  logic [SIZE-1:0] match;
  always_comb begin
    for (int i = 0; i < SIZE; i++) begin
      match[i] = valid[i] & ((data[i] & mask[i]) == (rd_data & mask[i]));
    end
  end
  logic [ADDR_SIZE-1:0] match_addr;
  logic match_valid;
  priority_encoder #(SIZE) enc (
      .in(match),
      .out(match_addr),
      .valid(match_valid)
  );

  always_ff @(posedge clk) begin
    if (~rst_n) begin
      valid <= 0;
      if (rd_en) begin
        rd_valid <= 0;
      end
    end else begin
      if (rd_en) begin
        rd_addr  <= match_addr;
        rd_valid <= match_valid;
      end else begin
        rd_valid <= 0;
      end
      if (wr_en) begin
        valid[wr_addr] <= wr_valid;
        data[wr_addr]  <= wr_data;
        mask[wr_addr]  <= wr_mask;
      end
    end
  end
endmodule
