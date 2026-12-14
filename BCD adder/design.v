module adder (
    input [3:0] a,b,input cin,
    output [3:0] sum,output cout
);
    wire [4:0] t=a+b+cin;
    wire adjust=(t>5'd9);
    wire [4:0] newt=adjust ? (t+5'd6) : t;
    assign sum=newt[3:0];
    assign cout=newt[4];
endmodule