`timescale 1ns / 1ps

module axis_pt_tb;
  logic clk, rst_n, wr_valid, wr_ready, rd_valid, rd_ready;
  logic [2:0] wr_data, wr_mask, rd_data, rd_mask;
  axis_pt #(3) pt (
      .clk(clk),
      .rst_n(rst_n),
      .wr_valid(wr_valid),
      .wr_ready(wr_ready),
      .wr_data(wr_data),
      .wr_mask(wr_mask),
      .rd_valid(rd_valid),
      .rd_ready(rd_ready),
      .rd_data(rd_data),
      .rd_mask(rd_mask)
  );
  int errors = 0;

  initial begin
    #100000;
    $display("time limit exceeded; halting");
    $finish;
  end

  initial begin
    clk = 0;
  end
  always begin
    #5;
    clk = !clk;
  end

  initial begin
    rst_n = 1;
    wr_valid = 0;
    rd_ready = 0;
  end

  task automatic reset();
    @(posedge clk);
    rst_n <= 0;
    @(posedge clk);
    rst_n <= 1;
  endtask

  task automatic check(input logic [2:0] data, input logic [2:0] mask);
    @(posedge clk);
    wr_valid <= 1;
    wr_data  <= data;
    wr_mask  <= mask;
    do begin
      @(posedge clk);
    end while (!wr_ready);
    wr_valid <= 0;

    @(posedge clk);
    rd_ready <= 1;
    do begin
      @(posedge clk);
    end while (!rd_valid);
    rd_ready <= 0;

    if (rd_data !== data) begin
      $display("wanted data %0b, got %0b", data, rd_data);
      errors++;
    end
    if (rd_mask !== mask) begin
      $display("wanted mask %0b, got %0b", mask, rd_mask);
      errors++;
    end
  endtask

  initial begin
    reset();
    for (int i = 0; i < 8; i++) begin
      for (int j = 0; j < 8; j++) begin
        check(i, j);
      end
    end

    if (errors == 0) begin
      $display("passed");
    end else begin
      $display("failed with %0d errors", errors);
    end
    $finish;
  end
endmodule
