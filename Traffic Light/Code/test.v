`timescale 1ps/1ps
module traffic_light_tb;

reg clk,rst;
wire [2:0] light;

traffic_light DUT (.clk(clk),.rst(rst),.light(light));

initial clk=1;
always #5 clk=~clk;
    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,traffic_light_tb);

        $monitor("Time=%0t | clk=%b | rst=%b | state=%b | light=%b",
                    $time, clk, rst, DUT.state, light);

            rst = 1; #12;
            rst = 0; #10;
            rst = 0; #10;
            rst = 0; #10;
            rst = 0; #10;
            rst = 0; #10;
            rst = 1; #10;
            rst = 0; #10;
            rst = 0; #10;
            rst = 0; #10;

        $finish;
    end  
endmodule