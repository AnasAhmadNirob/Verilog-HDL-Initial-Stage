`timescale 1ps/1ps

module ALU_8_tb;

reg [7:0] a,b;
reg [2:0] sel;
wire [7:0] y;
wire carry,zero;

ALU8 DUT(.a(a),.b(b),.sel(sel),.y(y),.carry(carry),.zero(zero));

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, ALU_8_tb);
    $monitor("time=%0t sel=%d a=%d b=%d y=%d carry=%b zero=%b",
          $time, sel, a, b, y, carry, zero);

            a = 8'b00010100; b = 8'b00001010; sel = 3'b000; #10;
            a = 8'b00010100; b = 8'b00001010; sel = 3'b001; #10;
            a = 8'b10101010; b = 8'b11001100; sel = 3'b010; #10;
            a = 8'b10101010; b = 8'b11001100; sel = 3'b011; #10;
            a = 8'b10101010; b = 8'b11001100; sel = 3'b100; #10;
            a = 8'b10101010; b = 8'b00000000; sel = 3'b101; #10;
            a = 8'b00000000; b = 8'b00010100; sel = 3'b110; #10;
            a = 8'b00010100; b = 8'b00000000; sel = 3'b111; #10;
            a = 8'b00001111; b = 8'b00001111; sel = 3'b001; #10;

    $finish;
end

endmodule