`timescale 1ps/1ps

module sequence_detector_tb;
    reg clk,rst,x;
    wire z;

    sequence_detector DUT(.clk(clk),.rst(rst),.x(x),.z(z));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, sequence_detector_tb);

        $monitor("Time=%0t | clk=%b | rst=%b | x=%b | state=%b | z=%b",
                 $time, clk, rst, x, DUT.state, z);

            rst = 1; x = 0; #12;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 1; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
        $finish;
    end
endmodule