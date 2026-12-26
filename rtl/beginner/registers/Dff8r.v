`timescale 1ns/1ps
`ifdef LOCAL_TEST
module Dff8r
`else
module top_module
`endif
(input clk,reset, input [7:0] d, output reg [7:0] q);
    always @(posedge clk) q <= reset ? 8'h00 : d;
endmodule
