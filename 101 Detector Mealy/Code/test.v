`timescale 1ps/1ps

module detec_101_tb;

    reg x,clk,rst_n;
    wire y;

    detec_101 DUT(.x(x),.clk(clk),.rst_n(rst_n),.y(y));

    initial clk=0;
    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,detec_101_tb);

        $monitor("Time=%0t | clk=%b | rst_n=%b | x=%b | y=%b",
                  $time,clk,rst_n,x,y);

            rst_n=0; x=0;
            #12 rst_n=1;

            // 101
            #8 x=1; #10 x=0; #10 x=1;

            // 10101
            #10 rst_n=0; x=0;
            #10 rst_n=1; x=1;
            #10 x=0; #10 x=1; #10 x=0; #10 x=1;

            // 101101
            #10 rst_n=0; x=0;
            #10 rst_n=1; x=1;
            #10 x=0; #10 x=1; #10 x=1; #10 x=0; #10 x=1;

            // 000111
            #10 rst_n=0; x=0;
            #10 rst_n=1; x=0;
            #10 x=0; #10 x=0; #10 x=1; #10 x=1; #10 x=1;

            #10 
        $finish;
    end
endmodule