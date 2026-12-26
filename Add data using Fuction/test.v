`timescale 1ps/1ps  
module add_data_tb;

    reg [7:0] a,b;
    wire [7:0] sum;
    wire cout;

   add_data DUT (.a(a),.b(b),.sum(sum),.cout(cout));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,add_data_tb);
        
        $monitor("Time=%0t a=%d b=%d sum=%d cout=%b", $time, a, b, sum, cout);

            a=10;  b=20;  #10;
            a=50;  b=70;  #10;
            a=200; b=100; #10;
            a=255; b=255; #10;
        $finish;
    end
endmodule