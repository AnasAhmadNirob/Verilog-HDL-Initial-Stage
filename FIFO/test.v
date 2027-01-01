`timescale 1ps/1ps

module fifo_tb;

    reg clk, rst, we, re;
    reg [7:0] din;
    wire [7:0] dout;
    wire full, empty;

    fifo #(4,8) DUT (
        .clk(clk),
        .rst(rst),
        .we(we),
        .re(re),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,fifo_tb);

        $monitor("Time=%0t rst=%b we=%b re=%b din=%d dout=%d full=%b empty=%b",
                        $time,rst,we,re,din,dout,full,empty);


            clk= 0; rst= 1; we= 0; re= 0; din= 0;

            #10 rst = 0;

            #10 we = 1; re = 0; din = 8'd10;
            #10 we = 1; re = 0; din = 8'd20;
            #10 we = 1; re = 0; din = 8'd30;
            #10 we = 1; re = 0; din = 8'd40;

            #10 we = 0; re = 1;
            #10 we = 0; re = 1;
            #10 we = 0; re = 1;
            #10 we = 0; re = 1;

            #10 we = 0; re = 0;

            #10 we = 1; re = 0; din = 8'd50;
            #10 we = 1; re = 0; din = 8'd60;

            #10 we = 0; re = 1;
            #10 we = 0; re = 1;

            #20;
        $finish;
    end
endmodule