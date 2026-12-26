`timescale 1ns/1ps
`ifdef LOCAL_TEST
module Count10
`else
module top_module
`endif
(input clk,reset, output reg [3:0] q);
    always @(posedge clk) begin
        if (reset || q==9) q <= 0;
        else q <= q + 4'd1;
    end
endmodule
