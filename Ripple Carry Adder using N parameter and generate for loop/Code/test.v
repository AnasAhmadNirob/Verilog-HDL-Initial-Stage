`timescale 1ps/1ps

module rca_tb;

    reg [15:0] a, b;
    reg cin;

    wire [15:0] sum;
    wire cout;

    rca #(.N(16)) DUT (.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));

    initial begin

        $dumpfile("output.vcd");
        $dumpvars(0, rca_tb);

        $monitor("Time=%0t | A=%d | B=%d | Cin=%b | Sum=%d | Cout=%b",
                  $time, a, b, cin, sum, cout);

            a = 16'd5;     b = 16'd3;     cin = 0;  #10;
            a = 16'd100;   b = 16'd50;    cin = 0;  #10;
            a = 16'd255;   b = 16'd1;     cin = 0;  #10;
            a = 16'hFFFF;  b = 16'd1;     cin = 0;  #10;
            a = 16'd10;    b = 16'd20;    cin = 1;  #10;
            a = 16'd15000; b = 16'd25000; cin = 1;  #10;
            a = 16'd32767; b = 16'd1;     cin = 0;  #10;
            a = 16'd40000; b = 16'd30000; cin = 1;  #10;
            a = 16'd60000; b = 16'd5000;  cin = 0;  #10;
            a = 16'd65535; b = 16'd65535; cin = 1;  #10;

        $finish;
    end 
endmodule