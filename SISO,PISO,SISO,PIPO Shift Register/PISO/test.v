`timescale 1ps/1ps

module piso_tb;
    reg clk,en,rst;
    reg [3:0] load;
    wire q;

    piso uut(.clk(clk),.en(en),.rst(rst),.load(load),.q(q));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,piso_tb);
        $monitor("Time=%0t clk=%b rst=%b en=%b load=%b q=%b",
                 $time,clk,rst,en,load,q);

            rst=1; en=0; load=4'b0000; #10;
            rst=0; en=1; load=4'b1011; #10;
            rst=0; en=0; load=4'b1011; #10;
            rst=0; en=0; load=4'b1011; #10;
            rst=0; en=0; load=4'b1011; #10;
            rst=0; en=0; load=4'b1011; #10;
            rst=0; en=1; load=4'b1101; #10;
            rst=0; en=0; load=4'b1101; #10;
            rst=0; en=0; load=4'b1101; #10;
            rst=0; en=0; load=4'b1101; #10;
            rst=1; en=0; load=4'b0000; #10;
        $finish;
    end
endmodule