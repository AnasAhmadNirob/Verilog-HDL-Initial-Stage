`timescale 1ps/1ps
module up_ctr_tb;
    reg clk,en,rst_n;
    wire [3:0] q;

    up_ctr DUT(.clk(clk),.en(en),.rst_n(rst_n),.q(q));
    
    initial clk=1;
    always #5 clk=~clk;
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,up_ctr_tb);

        $monitor("Time=%0t ps | rst_n=%b | en=%b | q=%b (%0d)", $time, rst_n, en, q, q);

            rst_n = 1'b0; en = 1'b0; #12;
            rst_n = 1'b1; en = 1'b0; #20;
            rst_n = 1'b1; en = 1'b1; #70;
            rst_n = 1'b1; en = 1'b0; #20;
            rst_n = 1'b1; en = 1'b1; #30;
            rst_n = 1'b0; en = 1'b1; #10;
            rst_n = 1'b1; en = 1'b1; #20;

        $finish;
    end
endmodule