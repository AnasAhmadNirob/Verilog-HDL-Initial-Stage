`timescale 1ps/1ps

module rom_256x8_tb;

    reg clk;
    reg [7:0] add;
    wire [7:0] data;

    rom_256x8 DUT (.clk(clk),.add(add),.data(data));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, rom_256x8_tb);

        $monitor("Time=%0t clk=%b add=%h data=%h", $time, clk, add, data);

                add = 8'h00;
            #10 add = 8'h01;
            #10 add = 8'h02;
            #10 add = 8'h03;
            #10 add = 8'h04;
            #10 add = 8'h05;
            #10 add = 8'h0A;
            #10 add = 8'h0F;
            #10 add = 8'h10;
            #10 add = 8'hFF;
            #10 

        $finish;
    end
endmodule