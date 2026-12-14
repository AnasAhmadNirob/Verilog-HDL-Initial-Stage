`timescale 1ps/1ps
module T_ff_tb;

    reg clk,t,rst_n,en;
    wire q;

    T_ff DUT (.t(t),.en(en),.clk(clk),.rst_n(rst_n),.q(q));

    initial clk=1;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,T_ff_tb);

         $monitor("T=%b en=%b clk=%b rst_n=%b Q=%b Time=%0t",
                  t, en, clk, rst_n, q, $time);

            rst_n = 0; en = 0; t = 0; #10;
            rst_n = 1; en = 1; t = 0; #10;
            rst_n = 1; en = 1; t = 1; #10;
            rst_n = 1; en = 1; t = 1; #10;
            rst_n = 1; en = 1; t = 0; #10;
            rst_n = 1; en = 1; t = 1; #10;
            rst_n = 1; en = 0; t = 1; #10;
        $finish;
    end
endmodule