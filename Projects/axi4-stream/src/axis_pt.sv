module axis_pt #(
    parameter int BEAT_SIZE = 8
) (
    input logic clk,
    input logic rst_n,
    input logic wr_valid,
    output logic wr_ready,
    input logic [BEAT_SIZE-1:0] wr_data,
    input logic [BEAT_SIZE-1:0] wr_mask,
    output logic rd_valid,
    input logic rd_ready,
    output logic [BEAT_SIZE-1:0] rd_data,
    output logic [BEAT_SIZE-1:0] rd_mask
);
  // I could just wire the inputs and outputs together, but then I wouldn't
  // learn anything. I'm having my module store the beat first, then pass it
  // along so I can implement sending and receiving more faithfully.

  logic has_beat;

  assign wr_ready = !has_beat;
  assign rd_valid = has_beat;

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      has_beat <= 0;
    end else begin
      if (has_beat) begin
        if (rd_ready) begin
          has_beat <= 0;
        end
      end else begin
        if (wr_valid) begin
          rd_data  <= wr_data;
          rd_mask  <= wr_mask;
          has_beat <= 1;
        end
      end
    end
  end
endmodule
