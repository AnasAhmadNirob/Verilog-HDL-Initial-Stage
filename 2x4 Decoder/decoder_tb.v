`timescale 1ps/1ps
module decoder_tb;

    reg [1:0] a;
    reg en;
    wire [3:0] i;

    decoder DUT (.a(a),.en(en),.i(i));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,decoder_tb);

        $monitor("a=%b  en=%b   i=%b    Time=%0t",a,en,i,$time);


            en = 0; a = 2'b00; #10;
            en = 1; a = 2'b00; #10;
            en = 1; a = 2'b01; #10;
            en = 1; a = 2'b10; #10;
            en = 1; a = 2'b11; #10;
            en = 0; a = 2'b10; #10;


        $finish;
    end
endmodule