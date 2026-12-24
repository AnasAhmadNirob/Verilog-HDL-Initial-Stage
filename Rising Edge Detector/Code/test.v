`timescale 1ps/1ps

module rising_edge_tb;

    reg clk, rst, x;
    wire y;

    rising_edge DUT (
        .clk(clk),
        .rst(rst),
        .x(x),
        .y(y)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, rising_edge_tb);
        
        $monitor("time=%0t rst=%b x=%b y=%b",
                  $time, rst, x, y);

            rst = 1; x = 0; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
            rst = 0; x = 1; #10;
            rst = 0; x = 0; #10;
        $finish;
    end
endmodule
