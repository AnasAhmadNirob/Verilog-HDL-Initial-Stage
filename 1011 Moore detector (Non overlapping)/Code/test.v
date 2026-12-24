`timescale 1ps/1ps

module detec_1011_tb;

    reg x,clk,rst;
    wire y;

    detec_1011 DUT(.x(x),.clk(clk),.rst(rst),.y(y));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,detec_1011_tb);

        $monitor("Time=%0t | clk=%b | rst=%b | x=%b | y=%b",
                  $time,clk,rst,x,y);

            rst=1; x=0;
            #12 rst=0;

            // 1011
            #8 x=1; #10 x=0; #10 x=1; #10 x=1;

            #10 rst=1; x=0;
            #10 rst=0;

            // 1011011
            #10 x=1; #10 x=0; #10 x=1; #10 x=1;
            #10 x=0; #10 x=1; #10 x=1;

            #10 rst=1; x=0;
            #10 rst=0;

            // 111000
            #10 x=1; #10 x=1; #10 x=1;
            #10 x=0; #10 x=0; #10 x=0;

            #10 rst=1; x=0;
            #10 rst=0;

            // 10111011
            #10 x=1; #10 x=0; #10 x=1; #10 x=1;
            #10 x=1; #10 x=0; #10 x=1; #10 x=1;

            #10 
        $finish;
    end
endmodule