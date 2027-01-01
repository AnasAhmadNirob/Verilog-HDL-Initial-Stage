`timescale 1ps/1ps

module lifo_tb;

    reg clk,rst,push,pop;
    reg [7:0] din;
    wire [7:0] top;
    wire full,empty;

    lifo #(2,8) DUT (
        .clk(clk),
        .rst(rst),
        .push(push),
        .pop(pop),
        .din(din),
        .top(top),
        .full(full),
        .empty(empty)
    );

    always #5 clk=~clk;

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,lifo_tb);

        $monitor("Time=%0t rst=%b push=%b pop=%b din=%h top=%h full=%b empty=%b",
                    $time,rst,push,pop,din,top,full,empty);

            clk=0;
            rst=1;
            push=0;
            pop=0;
            din=0;

            #10 rst=0;

            #10 push=1; din=8'h11;
            #10 din=8'h22;
            #10 din=8'h33;
            #10 din=8'h44;

            #10 push=0;

            #10 pop=1;
            #10 pop=1;
            #10 pop=1;
            #10 pop=1;

            #10 pop=0;

            #10
        $finish;
    end
endmodule
