`timescale 1ps/1ps
module SR_ff_tb;

    reg s,r,clk,rst_n,en;
    wire q;

    SR_ff DUT(.s(s),.r(r),.en(en),.clk(clk),.rst_n(rst_n),.q(q));

    initial clk=0;
    always #5 clk=~clk;
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,SR_ff_tb);

        $monitor("S=%b  R=%b    en=%b   clk=%b  rst_n=%b    Q=%b    Time=%0t",
                    s,r,en,clk,rst_n,q,$time);

            s=0; r=0; en=0; rst_n=0; #10;
            s=0; r=0; en=0; rst_n=1; #10;
            s=1; r=0; en=1; rst_n=1; #10;
            s=0; r=0; en=1; rst_n=1; #10;
            s=0; r=1; en=1; rst_n=1; #10;
            s=0; r=0; en=1; rst_n=1; #10;
            s=1; r=1; en=1; rst_n=1; #10;
            s=0; r=0; en=1; rst_n=0; #10;
        $finish;
    end
endmodule