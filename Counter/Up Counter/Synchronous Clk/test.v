`timescale 1ps/1ps

module up_cntr_tb;

    reg clk,rst_n,en;
    wire [3:0] q;

    up_cntr DUT (.clk(clk),.rst_n(rst_n),.en(en),.q(q));

    initial clk=1;
    always #5 clk=~clk;
    
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,up_cntr_tb);

       $monitor("Time=%0t ps rst_n=%b  en=%b  q=%b (%0d)",
                     $time, rst_n, en, q, q);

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