`timescale 1ps/1ps
module SR_Latch_tb;

    reg s,r,en;
    wire q;

    SR_Latch dut(.s(s),.r(r),.en(en),.q(q));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,SR_Latch_tb);

        $monitor("S=%b  R=%b    en=%b   Q=%b    Time=%0t",s,r,en,q,$time);

            en=1; s=0; r=1; #10; 
            en=1; s=1; r=1; #10; 
            en=1; s=1; r=0; #10; 
            en=1; s=1; r=1; #10; 
            en=1; s=0; r=0; #10; 

        $finish;
    end
endmodule