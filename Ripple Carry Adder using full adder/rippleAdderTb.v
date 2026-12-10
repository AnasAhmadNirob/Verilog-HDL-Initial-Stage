`timescale 1ps/1ps

module rippleAdderTb;

    reg [3:0] a,b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    ripple dut(.a(a),.b(b),.cin(cin),.sum(sum),.cout(cout));

    initial begin
        
        $monitor("a=%d  b=%d    cin=%d  sum=%d  carry=%d    Time=%0t",a,b,cin,sum,cout,$time);

            a = 0;  b = 0;  cin = 0;    #10;  

            a = 3;  b = 5;  cin = 0;    #10;  

            a = 7;  b = 4;  cin = 0;    #10;   

            a = 5;  b = 6;  cin = 1;    #10;   

            a = 8;  b = 6;  cin = 0;    #10;   

            a = 9;  b = 5;  cin = 0;    #10;   

            a = 7;  b = 7;  cin = 1;    #10;   

            a = 10; b = 4;  cin = 1;    #10;  
             
        $finish;

    end

endmodule 