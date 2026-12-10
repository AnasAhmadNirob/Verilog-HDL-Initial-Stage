`timescale 1ps/1ps
module mux_tb;

reg [3:0] a;
reg [1:0] sel;
wire y;

mux4 DUT(.a(a),.sel(sel),.y(y));

initial begin
        $monitor("Time=%0t  a=%b    sel=%b  y=%b",$time,a,sel,y);
            a = 4'b0001; sel = 2'b00; #10;
            a = 4'b0010; sel = 2'b01; #10;
            a = 4'b0100; sel = 2'b10; #10;
            a = 4'b1000; sel = 2'b11; #10;
            a = 4'b1010; sel = 2'b01; #10;
            a = 4'b1101; sel = 2'b10; #10;
        $finish;
    end
endmodule