`timescale 1ns/1ps
`ifdef LOCAL_TEST
module Adder3
`else
module top_module
`endif
(input [2:0] a,b, input cin, output [2:0] cout,sum);
    wire [2:0] p = a ^ b;
    wire [2:0] g = a & b;
    wire c1 = g[0] | (p[0] & cin);
    wire c2 = g[1] | (p[1] & c1);
    wire c3 = g[2] | (p[2] & c2);
    assign sum = p ^ {c2,c1,cin};
    assign cout = {c3,c2,c1};
endmodule
