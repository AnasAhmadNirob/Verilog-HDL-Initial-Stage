`timescale 1ps/1ps

module siso_tb;
    reg clk,en,rst,load;
    wire q;

    siso uut(.clk(clk),.en(en),.rst(rst),.load(load),.q(q));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,siso_tb);
        $monitor("Time=%0t clk=%b rst=%b en=%b load=%b q=%b",
                 $time,clk,rst,en,load,q);

            rst=1; en=0; load=0; #10;
            rst=0; en=1; load=1; #10;
            rst=0; en=1; load=0; #10;
            rst=0; en=1; load=1; #10;
            rst=0; en=1; load=1; #10;
            rst=0; en=0; load=0; #10;
            rst=0; en=1; load=0; #10;
            rst=0; en=1; load=0; #10;
            rst=0; en=1; load=0; #10;
            rst=1; en=0; load=0; #10;
        $finish;
    end
endmodule