`timescale 1ns / 1ps

module binary_cam_tb;
  logic clk, rst_n, rd_en, rd_valid, wr_en, wr_valid;
  logic [1:0] rd_data, rd_addr, wr_addr, wr_data;
  binary_cam #(
      .SIZE(4),
      .DATA_SIZE(2)
  ) dut (
      .*
  );
  int errors;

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

  task automatic reset();
    @(posedge clk);
    rst_n = 0;
    @(posedge clk);
    rst_n = 1;
  endtask

  task automatic write(logic [1:0] addr, logic [1:0] data, logic valid);
    @(posedge clk);
    wr_en <= 1;
    wr_addr <= addr;
    wr_data <= data;
    wr_valid <= valid;
    @(posedge clk);
    wr_en <= 0;
  endtask

  task automatic check(logic [1:0] data, logic [1:0] addr, logic valid);
    @(posedge clk);
    rd_en   <= 1;
    rd_data <= data;
    @(posedge clk);
    rd_en <= 0;
    #1;
    if (valid) begin
      if (rd_addr !== addr) begin
        $display("data=%0b: wanted addr %0b, got %0b", data, addr, rd_addr);
        errors++;
      end
    end
    if (rd_valid !== valid) begin
      $display("data=%0b: wanted valid %0b, got %0b", data, valid, rd_valid);
      errors++;
    end
  endtask

  initial begin
    $display("testing reset");
    reset();
    for (int i = 0; i < 4; i++) begin
      check(i, 0, 0);
    end

    $display("testing write and read");
    write(1, 0, 1);
    for (int i = 0; i < 4; i++) begin
      if (i == 0) begin
        check(i, 1, 1);
      end else begin
        check(i, 0, 0);
      end
    end

    $display("testing priority");
    write(0, 0, 1);
    for (int i = 0; i < 4; i++) begin
      if (i == 0) begin
        check(i, 0, 1);
      end else begin
        check(i, 0, 0);
      end
    end

    $display("testing invalidate");
    write(0, 0, 0);
    for (int i = 0; i < 4; i++) begin
      if (i == 0) begin
        check(i, 1, 1);
      end else begin
        check(i, 0, 0);
      end
    end

    $display("testing overwrite");
    write(1, 1, 1);
    for (int i = 0; i < 4; i++) begin
      if (i == 1) begin
        check(i, 1, 1);
      end else begin
        check(i, 0, 0);
      end
    end

    $display("testing multiple");
    write(0, 2, 1);
    write(2, 0, 1);
    check(0, 2, 1);
    check(1, 1, 1);
    check(2, 0, 1);
    check(3, 0, 0);

    if (errors == 0) begin
      $display("passed");
    end else begin
      $display("failed with %0d errors", errors);
    end
    $finish;
  end
endmodule
