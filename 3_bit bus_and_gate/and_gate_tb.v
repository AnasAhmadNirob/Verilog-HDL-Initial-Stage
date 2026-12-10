`timescale 1ps/1ps

module and_gate_tb;
reg  [2:0]a,b;
wire [2:0] y;

and_gate dut(.a(a),.b(b),.y(y));

initial begin
    $monitor("a=%b  b=%b    y=%b    Time=%0t",a,b,y,$time);
    a= 3'd0     ;b= 3'd0    ;   #10;
    a= 3'd1     ;b= 3'd4    ;   #10;
    a= 3'd2     ;b= 3'd5    ;   #10;
    a= 3'd3     ;b= 3'd6    ;   #10;
    
    $finish;
end

endmodule