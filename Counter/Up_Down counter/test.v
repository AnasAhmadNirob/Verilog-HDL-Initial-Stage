`timescale 1ps/1ps
module up_dwn_cntr_tb;
    reg clk,rst_n,en,m;
    wire [3:0] q;

    up_dwn_cntr DUT(.clk(clk),.rst_n(rst_n),.en(en),.m(m),.q(q));

    initial clk=1;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,up_dwn_cntr_tb);

        $monitor("Time=%0t clk=%b rst_n=%b en=%b m=%b q=%b",
                 $time,clk,rst_n,en,m,q);

            rst_n = 0; en = 0; m = 0; #12;
            rst_n = 1; en = 0; m = 0; #10;
            rst_n = 1; en = 1; m = 1; #50;
            rst_n = 1; en = 1; m = 0; #50;
            rst_n = 1; en = 0; m = 1; #20;
            rst_n = 1; en = 1; m = 1; #40;
            rst_n = 0; en = 0; m = 0; #12;
            rst_n = 1; en = 1; m = 0; #50;
        $finish;    
    end
endmodule