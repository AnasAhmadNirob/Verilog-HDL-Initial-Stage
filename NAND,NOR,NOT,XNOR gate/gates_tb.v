`timescale 1ps/1ps
module gates_tb;

    reg [3:0] a4,b4;
    wire [3:0] y4not,y4nor;

    reg a1,b1;
    wire y1nand,y1xnor;

    not_gate u1(.a(a4),.y(y4not));
    nor_gate u2(.a(a4),.b(b4),.y(y4nor));
    nand_gate u3(.a(a1),.b(b1),.y(y1nand));
    xnor_gate u4(.a(a1),.b(b1),.y(y1xnor));

   initial begin

        $monitor("a4=%b b4=%b not=%b nor=%b \n \ta1=%b b1=%b nand=%b xnor=%b time=%0t",
                        a4,b4,y4not,y4nor,a1,b1,y1nand,y1xnor,$time);

        a4 = 4'b1010;
        b4 = 4'b0101;

        a1 = 0; b1 = 0; #10;
        a1 = 0; b1 = 1; #10;
        a1 = 1; b1 = 0; #10;
        a1 = 1; b1 = 1; #10;

        $finish;

    end
endmodule