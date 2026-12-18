`timescale 1ps/1ps
module pipo_tb;
    reg clk,rst,en;
    reg [3:0] load;
    wire [3:0] q;

    pipo uut(.clk(clk),.rst(rst),.en(en),.load(load),.q(q));

    initial clk=0;
    always #5 clk=~clk;
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,pipo_tb);
        $monitor("Time=%0t rst=%b en=%b load=%b q=%b",
                $time,rst,en,load,q);

            rst=1; en=0; load=4'b0000; #10;
            rst=0; en=1; load=4'b1010; #10;
            rst=0; en=1; load=4'b1100; #10;
            rst=0; en=0; load=4'b1111; #10;
            rst=0; en=1; load=4'b0011; #10;
            rst=0; en=1; load=4'b1111; #10;
            rst=1; en=1; load=4'b1010; #10;
            rst=0; en=1; load=4'b0101; #10;
        $finish;
    end
endmodule