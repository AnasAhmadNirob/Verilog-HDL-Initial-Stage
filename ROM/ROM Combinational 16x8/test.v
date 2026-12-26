`timescale 1ps/1ps
module rom_16x8_tb;

    reg [3:0] add;
    wire [7:0] data;

    rom_16x8 DUT (.add(add),.data(data));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, rom_16x8_tb);

        $monitor("Time=%0t add=%h data=%h", $time, add, data);

                add = 4'h0;
            #10 add = 4'h1;
            #10 add = 4'h2;
            #10 add = 4'h3;
            #10 add = 4'h4;
            #10 add = 4'h5;
            
        $finish;
    end
endmodule