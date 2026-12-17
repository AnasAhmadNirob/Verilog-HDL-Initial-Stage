`timescale 1ps/1ps
module ring_cntr_tb;
    reg clk,en,rst_n;
    wire [3:0] q;

    ring_cntr DUT(.clk(clk),.en(en),.rst_n(rst_n),.q(q));

    initial clk=0;
    always #5 clk=~clk;
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,ring_cntr_tb);

        $monitor("Time=%0t clk=%b rst_n=%b en=%b q=%b",
                 $time,clk,rst_n,en,q);

            rst_n=0; en=0; #12;
            rst_n=1; en=0; #10;
            rst_n=1; en=1; #40;
            rst_n=1; en=0; #20;
            rst_n=1; en=1; #40;
            rst_n=0; en=0; #12;
            rst_n=1; en=1; #40;
        $finish;
    end
endmodule