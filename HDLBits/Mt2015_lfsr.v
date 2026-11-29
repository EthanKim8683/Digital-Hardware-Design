module top_module (
	input [2:0] SW,      // R
	input [1:0] KEY,     // L and clk
	output [2:0] LEDR);  // Q
	// I don't know what a DE1-SoC board is but I'll try
    wire [2:0] LEDR_next;
    always @(*) begin
        LEDR_next = {LEDR[1:0], LEDR[2]};
        LEDR_next[2] ^= LEDR[2];
    end
    always @(posedge KEY[0]) begin
        if (KEY[1]) begin
            LEDR <= SW;
        end else begin
            LEDR <= LEDR_next;
        end
    end
endmodule

