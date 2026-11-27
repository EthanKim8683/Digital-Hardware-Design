module full_adder #(
    parameter int WIDTH = 8
) (
    input logic [WIDTH-1:0] a,
    input logic [WIDTH-1:0] b,
    input logic cin,
    output logic [WIDTH-1:0] sum,
    output logic cout
);
  if (WIDTH == 1) begin : g_base
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
  end else begin : g_rec
    logic [WIDTH:0] c;
    assign c[0] = cin;
    full_adder #(1) adders[WIDTH-1:0] (
        .a(a),
        .b(b),
        .cin(c[WIDTH-1:0]),
        .sum(sum),
        .cout(c[WIDTH:1])
    );
    assign cout = c[WIDTH];
  end
endmodule
