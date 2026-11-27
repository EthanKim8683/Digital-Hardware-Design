`timescale 1ns / 1ps

module full_adder_tb;
  logic [3:0] a, b, sum;
  logic cin, cout;
  full_adder #(4) dut (.*);
  int errors, want_sum, want_cout;

  initial begin
    #100000;
    $display("time limit exceeded; halting");
    $finish;
  end

  initial begin
    for (int i = 0; i < 16; i++) begin
      for (int j = 0; j < 16; j++) begin
        for (int k = 0; k < 2; k++) begin
          a   = i;
          b   = j;
          cin = k;
          #1;

          want_sum = (i + j + k) & 4'hF;
          if (sum !== want_sum) begin
            $display("a=%0d, b=%0d, cin=%0d: wanted sum %0d, got %0d", i, j, k, want_sum, sum);
            errors++;
          end

          want_cout = (i + j + k) >> 4;
          if (cout !== want_cout) begin
            $display("a=%0d, b=%0d, cin=%0d: wanted cout %0d, got %0d", i, j, k, want_cout, cout);
            errors++;
          end
        end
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
