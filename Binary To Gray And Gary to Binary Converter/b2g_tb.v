//Testbench for Binary to Gray converter

`timescale 1ps/1ps

module b2g_tb;

reg [3:0] b;
wire [3:0] g;

b2g DUT(.b(b),.g(g));

    initial begin
        
        $dumpfile("output.vcd");
        $dumpvars(0,b2g_tb);

        $monitor("Binary=%b Gray=%b Time=%0t",b,g,$time);

            b = 4'b0000; #10;
            b = 4'b0001; #10;
            b = 4'b0010; #10;
            b = 4'b0011; #10;
            b = 4'b0100; #10;
            b = 4'b0101; #10;
            b = 4'b0110; #10;
            b = 4'b0111; #10;
            b = 4'b1000; #10;
            b = 4'b1001; #10;
            b = 4'b1010; #10;
            b = 4'b1011; #10;
            b = 4'b1100; #10;
            b = 4'b1101; #10;
            b = 4'b1110; #10;
            b = 4'b1111; #10;
        $finish;
    end
endmodule
