`timescale 1ps/1ps
module generator_tb;

    reg [7:0] data;
    wire parity;

    generator uut(.data(data),.parity(parity));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,generator_tb);

        $monitor("data=%b   parity=%b   Time=%0t",data,parity,$time);
            data = 8'b00000000; #10;
            data = 8'b00000001; #10;
            data = 8'b00000011; #10;
            data = 8'b00000111; #10;
            data = 8'b10101010; #10;
            data = 8'b11111111; #10;    
        $finish;
    end
endmodule