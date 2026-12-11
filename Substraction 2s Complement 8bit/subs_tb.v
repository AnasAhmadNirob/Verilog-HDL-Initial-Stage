`timescale 1ps/1ps
module subs_tb;

    reg [7:0] a,b;
    wire [7:0] diff;
    wire borrow;

    subs8 dut(.a(a),.b(b),.diff(diff),.borrow(borrow));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,subs_tb);

        $monitor("a=%b  b=%b    diff=%b borrow=%b   Time=%0t",a,b,diff,borrow,$time);

            a = 8'd20;  b = 8'd10;  #10;
            a = 8'd50;  b = 8'd25;  #10;
            a = 8'd15;  b = 8'd15;  #10;
            a = 8'd10;  b = 8'd20;  #10;
            a = 8'd0;   b = 8'd1;   #10;
            a = 8'd255; b = 8'd1;   #10;

        $finish;
    end

endmodule