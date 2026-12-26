`timescale 1ns/1ps
`ifdef LOCAL_TEST
module Vectorr
`else
module top_module
`endif
(input [7:0] in, output [7:0] out);
    genvar i;
    generate for (i=0;i<8;i=i+1) begin: mirror
        assign out[i] = in[7-i];
    end endgenerate
endmodule
