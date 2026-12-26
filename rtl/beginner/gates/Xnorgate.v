`timescale 1ns/1ps
`ifdef LOCAL_TEST
module Xnorgate
`else
module top_module
`endif
(input a,b, output out);
    assign out = ~(a ^ b);
endmodule
