`timescale 1ps/1ps
module D_ff_tb;

    reg d,clk,en,rst_n;
    wire q;

    D_ff DUT(.d(d),.clk(clk),.en(en),.rst_n(rst_n),.q(q));

    initial clk=1;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,D_ff_tb);


        $monitor("D=%b en=%b clk=%b rst_n=%b Q=%b Time=%0t",
                  d, en, clk, rst_n, q, $time);

            rst_n = 0; en = 0; d = 0; #10;
            rst_n = 1; en = 1; d = 0; #10;
            rst_n = 1; en = 1; d = 1; #10;
            rst_n = 1; en = 1; d = 0; #10;
            rst_n = 1; en = 1; d = 1; #10;
            rst_n = 1; en = 0; d = 0; #10;
            rst_n = 1; en = 0; d = 1; #10;
        $finish;
    end
endmodule