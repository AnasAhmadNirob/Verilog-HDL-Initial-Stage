`timescale 1ps/1ps
module toggle_fsm_tb;

reg clk,x,rst;
wire y;

toggle_fsm DUT (.clk(clk),.x(x),.rst(rst),.y(y));

initial clk=0;
always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,toggle_fsm_tb);

        $monitor("Time=%0t  clk=%b  rst=%b  x=%b  state=%b  y=%b",
                    $time, clk, rst, x, DUT.state, y);

            rst = 1; x = 0; #12;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 1; #10;
            rst = 1; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
        $finish;
    end
endmodule