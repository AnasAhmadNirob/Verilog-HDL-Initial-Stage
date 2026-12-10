`timescale 1ps/1ps
module sevenSeg_tb;

    reg [3:0] bcd;
    wire [6:0] seg;

    sevenSeg DUT (.bcd(bcd),.seg(seg));

        initial begin
            
            $dumpfile("sevenSeg.vcd");
            $dumpvars(0,sevenSeg_tb);

            $monitor("BCD=%b    Seg=%d  Time=%0t",bcd,seg,$time);

                bcd = 0; #10;
                bcd = 1; #10;
                bcd = 2; #10;
                bcd = 3; #10;
                bcd = 4; #10;
                bcd = 5; #10;
                bcd = 6; #10;
                bcd = 7; #10;
                bcd = 8; #10;
                bcd = 9; #10;

            $finish;
        end
endmodule