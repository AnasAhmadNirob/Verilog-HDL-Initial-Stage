`timescale 1ps/1ps

module or_gate_3bit_tb;

reg [3:0] a,b;
wire [3:0] y;

or_gate_3bit dut(.a(a),.b(b),.y(y));

initial begin
    $monitor("a=%b  b=%b    y=%b    t=%0t",a,b,y,$time);

        a = 4'd0; b = 4'd0; #10;
        a = 4'd1; b = 4'd2; #10;
        a = 4'd3; b = 4'd4; #10;
        a = 4'd5; b = 4'd6; #10;
        a = 4'd7; b = 4'd8; #10;

        $finish;
end
endmodule