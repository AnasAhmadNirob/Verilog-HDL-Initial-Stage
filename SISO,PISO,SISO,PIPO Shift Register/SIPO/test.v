`timescale 1ps/1ps
`timescale 1ps/1ps

module sipo_tb;
    reg clk,en,rst_n,load;
    wire [3:0] q;

    sipo uut(.clk(clk),.en(en),.rst_n(rst_n),.load(load),.q(q));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,sipo_tb);
        $monitor("Time=%0t clk=%b rst_n=%b en=%b load=%b q=%b",
                  $time,clk,rst_n,en,load,q);

            rst_n=0; en=0; load=0; #10;
            rst_n=1; en=1; load=1; #10;
            rst_n=1; en=1; load=0; #10;
            rst_n=1; en=1; load=1; #10;
            rst_n=1; en=1; load=1; #10;
            rst_n=1; en=0; load=0; #10;
            rst_n=1; en=1; load=0; #10;
            rst_n=0; en=1; load=1; #10;
            rst_n=1; en=1; load=1; #10;
        $finish;
    end
endmodule