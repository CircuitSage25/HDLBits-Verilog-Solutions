`timescale 1ns/1ps
module bench;

    reg a,b,cin,clk=0,reset;
    reg [7:0] data,reverse_ref;
    reg [2:0] x,y,carry_ref;
    wire same;
    wire [7:0] reversed,q;
    wire [2:0] cout,sum;
    wire [3:0] decade;
    Xnorgate g(a,b,same);
    Vectorr v(data,reversed);
    Adder3 ad(x,y,cin,cout,sum);
    Dff8r ff(clk,reset,data,q);
    Count10 counter(clk,reset,decade);
    integer i,k,mask,age,total;
    reg [7:0] last;
    initial begin
        `ifndef VERILATOR
        $dumpfile("build/trace.vcd");
        $dumpvars(0,bench);
`endif
        age=0;
        for(i=0;i<512;i=i+1) begin
            data=i[7:0];
            {a,b}=i[1:0];
            {x,y,cin}=i[6:0];
            reset=(i==0 || i==17 || i==18 || i==255 || i==511);
            for(k=0;k<8;k=k+1) reverse_ref[7-k]=data[k];
            for(k=0;k<3;k=k+1) begin
                mask=(2<<k)-1;
                carry_ref[k]=((int'(x)&mask)+(int'(y)&mask)+int'(cin))>mask;
            end
            total=int'(x)+int'(y)+int'(cin);
            #4;
            assert(same===(a==b) && reversed===reverse_ref && sum===total[2:0]
                   && cout===carry_ref) else $fatal(1,"combinational case %d",i);
            if(i>0)
                assert(q===last && int'(decade)===(age%10))
                    else $fatal(1,"early state change %d",i);
            #1 clk=1;
            age=reset ? 0 : age+1;
            last=reset ? 0 : data;
            #1;
            assert(q===last && int'(decade)===(age%10))
                else $fatal(1,"post-edge case %d",i);
            #4 clk=0;
        end
        $display("PASS 512 cycles | 5 exercises | 256 bytes | 128 adder inputs | 5 reset edges");
        $finish;
    end

endmodule
