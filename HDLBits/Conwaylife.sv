module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q );
    wire [3:0] counts[256];
    wire [255:0] q_next;
    always @(*) begin
        for (int i = 0; i < 256; i++) begin
            counts[i] = 0;
        end
        for (int i = 0; i < 256; i++) begin
            counts[(i & 'hF0) | ((i + 'hF) & 'hF)] += q[i];
            counts[(i & 'hF0) | ((i + 'h1) & 'hF)] += q[i];
            counts[((i + 'hF0) & 'hF0) | (i & 'hF)] += q[i];
            counts[((i + 'h10) & 'hF0) | (i & 'hF)] += q[i];
            counts[((i + 'hF0) & 'hF0) | ((i + 'hF) & 'hF)] += q[i];
            counts[((i + 'hF0) & 'hF0) | ((i + 'h1) & 'hF)] += q[i];
            counts[((i + 'h10) & 'hF0) | ((i + 'hF) & 'hF)] += q[i];
            counts[((i + 'h10) & 'hF0) | ((i + 'h1) & 'hF)] += q[i];
        end
        for (int i = 0; i < 256; i++) begin
            q_next[i] = (counts[i] == 3) || (q[i] && counts[i] == 2);
        end
    end
    
    always @(posedge clk) begin
        if (load) begin
            q <= data;
        end else begin
        	q <= q_next;
        end
    end
endmodule

