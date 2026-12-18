
`timescale 1ps/1ps

module mod_n_cntr_tb;

    reg clk, en, rst, m;
    wire [7:0] q;
    wire tc;

    mod_n_cntr #(.N(22), .W(8)) dut (
            .clk(clk),
            .en(en),
            .rst(rst),
            .m(m),
            .q(q),
            .tc(tc)
        );

    initial clk=0;
    always #5 clk = ~clk;

    initial begin

        $dumpfile("output.vcd");
        $dumpvars(0,mod_n_cntr_tb);

        $monitor("Time=%0t   rst=%b    en=%b  m=%b     q=%d    tc=%b",
                 $time, rst, en, m, q, tc);

            rst=1; en=0; m=1; #10;
            rst=0; en=1; m=1; #110;
            rst=0; en=1; m=0; #110;
            rst=0; en=0; m=0; #20;
            rst=1; en=0; m=1; #10;
        $finish;
    end
endmodule
