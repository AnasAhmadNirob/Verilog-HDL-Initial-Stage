`timescale 1ps/1ps

module barrel8L_tb;

    reg [7:0] d;
    reg [2:0] sh;
    wire [7:0] y;

    barrel8L DUT(.d(d),.sh(sh),.y(y));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,barrel8L_tb);

        $monitor("d=%b  sh=%b   y=%b    Time=%0t",d,sh,y,$time);


            d = 8'b00001011; sh = 3'b000; #10;
            d = 8'b00001011; sh = 3'b001; #10;
            d = 8'b00001011; sh = 3'b010; #10;
            d = 8'b00001011; sh = 3'b011; #10;
            d = 8'b00001011; sh = 3'b100; #10;
            d = 8'b00001011; sh = 3'b101; #10;
            d = 8'b00001011; sh = 3'b110; #10;
            d = 8'b00001011; sh = 3'b111; #10;


        $finish;
    end

endmodule