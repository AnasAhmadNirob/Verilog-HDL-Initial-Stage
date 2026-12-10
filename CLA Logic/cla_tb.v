`timescale 1ps/1ps

module cla_tb;

    reg [3:0] a,b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    cla dut(.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));

    initial begin
        
        $monitor("a=%d  b=%d    cin=%d  sum=%d  cout=%d Time=%0t",
                                        a,b,cin,sum,cout,$time);

            a = 0;  b = 0;  cin = 0;  #10;
            a = 3;  b = 5;  cin = 0;  #10;
            a = 7;  b = 6;  cin = 0;  #10;
            a = 15; b = 1;  cin = 0;  #10;
            a = 10; b = 5;  cin = 1;  #10;

        $finish;

    end
    
endmodule