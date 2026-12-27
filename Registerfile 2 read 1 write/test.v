`timescale 1ps/1ps

module reg_file_tb;

    reg clk, we;
    reg [2:0] waddr, raddr1, raddr2;
    reg [7:0] din;
    wire [7:0] dout1, dout2;

    reg_file DUT (.clk(clk),.we(we),.waddr(waddr),
                    .raddr1(raddr1),.raddr2(raddr2),.din(din),
                            .dout1(dout1),.dout2(dout2) );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, reg_file_tb);

        $monitor("Time=%0t | we=%b | waddr=%d | din=%h | raddr1=%d | dout1=%h | raddr2=%d | dout2=%h",
                  $time, we, waddr, din, raddr1, dout1, raddr2, dout2);

        
            we=0; waddr=0; din=0; raddr1=0; raddr2=0;

            
            #10 we=1; waddr=1; din=8'hAA; raddr1=1; raddr2=0;
            #10 we=1; waddr=2; din=8'hBB; raddr1=1; raddr2=2;
            #10 we=1; waddr=3; din=8'hCC; raddr1=2; raddr2=3;
            #10 we=1; waddr=4; din=8'hDD; raddr1=3; raddr2=4;
            #10 we=1; waddr=5; din=8'hEE; raddr1=4; raddr2=5;

            #10 we=0; waddr=0; din=0; raddr1=1; raddr2=2;
            #10 we=0; waddr=0; din=0; raddr1=3; raddr2=4;
            #10 we=0; waddr=0; din=0; raddr1=5; raddr2=0;

            
            #10 we=1; waddr=0; din=8'hFF; raddr1=0; raddr2=1;
            #10 we=0; waddr=0; din=0; raddr1=0; raddr2=0;

            #10 
        $finish;
    end
endmodule