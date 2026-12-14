`timescale 1ps/1ps
module JK_ff_tb;

    reg j,k,en,clk,rst_n;
    wire q;

    JK_ff DUT(.j(j),.k(k),.en(en),.clk(clk),.rst_n(rst_n),.q(q));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,JK_ff_tb);

        $monitor("J=%b  K=%b    en=%b   clk=%b  rst_n=%b    Q=%b    Time=%0t",
                    j,k,en,clk,rst_n,q,$time);

            rst_n = 0; en = 0; j = 0; k = 0; #10;
            rst_n = 1; en = 1; j = 0; k = 0; #10;
            rst_n = 1; en = 1; j = 0; k = 1; #10;
            rst_n = 1; en = 1; j = 1; k = 0; #10;
            rst_n = 1; en = 1; j = 1; k = 1; #10;
            rst_n = 1; en = 1; j = 1; k = 1; #10;
            rst_n = 1; en = 0; j = 1; k = 0; #10;
        $finish;     
    end
endmodule