`timescale 1ps/1ps
module ram_single_tb;

    reg clk, we;
    reg [15:0] addr;
    reg [7:0] din;
    wire [7:0] dout;

    ram_single DUT (.clk(clk),.we(we),.addr(addr),
                        .din(din),.dout(dout));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,ram_single_tb);

        $monitor("Time=%0t WE=%b ADDR=%d DIN=%h DOUT=%h",
                 $time,we,addr,din,dout);

                we=0; addr=0;  din=8'h00;
            #10; we=1; addr=5;  din=8'hA5;
            #10; we=0; addr=5;  din=8'h00;
            #10; we=1; addr=10; din=8'h3C;
            #10; we=0; addr=10; din=8'h00;
            #10; we=0; addr=5;  din=8'h00;
            #10; we=0; addr=10; din=8'h00;
            #10;

        $finish;
    end
endmodule
