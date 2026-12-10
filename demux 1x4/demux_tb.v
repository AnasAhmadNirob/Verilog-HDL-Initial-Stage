`timescale 1ps/1ps
module demux_tb;

reg a;
reg [1:0] sel;
wire [3:0] y;

demux4 DUT(.a(a),.sel(sel),.y(y));

    initial begin
        $monitor("Time=%0t  a=%b    sel=%b  y=%b",$time,a,sel,y);

            a = 1'b1; sel = 2'b00; #10;
            a = 1'b1; sel = 2'b01; #10;
            a = 1'b1; sel = 2'b10; #10;
            a = 1'b1; sel = 2'b11; #10;
            a = 1'b0; sel = 2'b10; #10;
            a = 1'b0; sel = 2'b01; #10;

        $finish;
    end
endmodule