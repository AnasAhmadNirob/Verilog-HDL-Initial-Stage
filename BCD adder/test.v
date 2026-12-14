`timescale 1ps/1ps
module adder_tb;

    reg [3:0] a,b;
    reg cin;
    wire cout;
    wire [3:0] sum;

    adder DUT(.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,adder_tb);

        $monitor("a=%d  b=%d    cin=%d  sum=%d  cout=%d Time=%0t"
                    ,a,b,cin,sum,cout,$time);
        

            a=4'd4; b=4'd5; cin=0; #10;   
            a=4'd7; b=4'd5; cin=0; #10;   
            a=4'd9; b=4'd9; cin=0; #10;   
            a=4'd9; b=4'd9; cin=1; #10;   
            a=4'd3; b=4'd2; cin=1; #10;  
            a=4'd8; b=4'd4; cin=1; #10;   
        $finish;
    end
endmodule