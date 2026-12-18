`timescale 1ps/1ps

module lfsr8_tb;

reg clk,en,rst;
wire [7:0] q;

lfsr8 DUT(.clk(clk),.en(en),.rst(rst),.q(q));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,lfsr8_tb);

        $monitor("Time=%0t rst=%b en=%b q=%b",
                $time,rst,en,q);

            rst=1; en=0; #10;
            rst=0; en=1; #10;
            rst=0; en=0; #20;
            rst=0; en=1; #10;
            rst=1; en=0; #40;
            rst=0; en=1; #80;
        $finish;
    end
endmodule