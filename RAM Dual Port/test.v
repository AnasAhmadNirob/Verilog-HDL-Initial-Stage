`timescale 1ps/1ps
module ram_dual_tb;

    parameter AW = 6, DW = 8;

    reg clk, we;
    reg [AW-1:0] wradd, radd;
    reg [DW-1:0] din;
    wire [DW-1:0] dout;

    ram_dual #(.AW(AW), .DW(DW)) DUT (.clk(clk),.we(we),.wradd(wradd),
                                        .radd(radd),.din(din),.dout(dout));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, ram_dual_tb);

        $monitor("Time=%0t | we=%b | wradd=%d | radd=%d | din=%h | dout=%h",
                  $time, we, wradd, radd, din, dout);

             we=0; wradd=0; radd=0; din=0;

            // Write Operation
            #10 we=1; wradd=0; radd=0; din=8'hAA;
            #10 we=1; wradd=1; radd=0; din=8'hBB;
            #10 we=1; wradd=2; radd=1; din=8'hCC;
            #10 we=1; wradd=3; radd=2; din=8'hDD;
            #10 we=1; wradd=4; radd=3; din=8'hEE;

            // Read Operation
            #10 we=0; wradd=0; radd=0; din=0;
            #10 we=0; wradd=0; radd=1; din=0;
            #10 we=0; wradd=0; radd=2; din=0;
            #10 we=0; wradd=0; radd=3; din=0;
            #10 we=0; wradd=0; radd=4; din=0;

            #10 
        $finish;
    end
endmodule