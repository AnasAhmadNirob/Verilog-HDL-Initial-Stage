`timescale 1ps/1ps
module dwn_ctr_tb;

    reg clk,rst_n,en;
    wire [3:0] q;

    dwn_ctr DUT(.clk(clk),.rst_n(rst_n),.en(en),.q(q));

    initial clk=1;
    always #5 clk=~clk;
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,dwn_ctr_tb);

        $monitor("Time=%0t clk=%b rst_n=%b en=%b q=%d",
              $time, clk, rst_n, en, q);

            rst_n = 0; en = 0; #10;
            rst_n = 1; en = 0; #10;
            rst_n = 1; en = 1; #10;
            rst_n = 1; en = 1; #10;
            rst_n = 1; en = 1; #10;
            rst_n = 1; en = 1; #10;
            rst_n = 1; en = 0; #10;
            rst_n = 1; en = 1; #10;
            rst_n = 0; en = 1; #10;
            rst_n = 1; en = 1; #10;
        $finish;
    end
endmodule