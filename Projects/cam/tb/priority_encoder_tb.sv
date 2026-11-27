`timescale 1ns / 1ps

module priority_encoder_tb;
  logic [7:0] in;
  logic [2:0] out;
  logic valid;
  priority_encoder #(8) dut (.*);
  int errors, want_out, want_valid;

  initial begin
    #100000;
    $display("time limit exceeded; halting");
    $finish;
  end

  initial begin
    for (int i = 1; i < (1 << 8); i++) begin
      in = i;
      #1;

      if (i == 0) begin
        want_out   = 0;
        want_valid = 0;
      end else begin
        want_out = 0;
        while (in[want_out] == 0) begin
          want_out++;
        end
        want_valid = 1;
      end
      if (out !== want_out) begin
        $display("in=%0b: wanted out %0d, got %0d", 8'(i), want_out, out);
      end
      if (valid !== want_valid) begin
        $display("in=%0b: wanted valid %0b, got %0b", 8'(i), want_valid, valid);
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
