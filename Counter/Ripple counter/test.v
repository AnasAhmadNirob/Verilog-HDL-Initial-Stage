`timescale 1ps/1ps

module ripple_cntr_tb;

    reg clk,rst_n,en;
    wire [3:0] q;

    ripple_cntr DUT(.clk(clk),.rst_n(rst_n),.en(en),.q(q));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,ripple_cntr_tb);

        $monitor("Time=%0t clk=%b rst_n=%b en=%b q=%b",
                 $time,clk,rst_n,en,q);

            rst_n=0; en=0; #12;
            rst_n=1; en=0; #10;
            rst_n=1; en=1; #60;
            rst_n=1; en=0; #20;
            rst_n=1; en=1; #40;
            rst_n=0; en=0; #12;
            rst_n=1; en=1; #80;
        $finish;
    end

endmodule