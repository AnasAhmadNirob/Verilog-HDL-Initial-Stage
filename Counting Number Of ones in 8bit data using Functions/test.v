`timescale 1ps/1ps

module cont_tb;

    reg [7:0] given;
    wire [3:0] result;

    cont DUT (
        .given(given),.result(result));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0, cont_tb);

        $monitor("Time=%0t given=%b result=%d", $time, given, result);

            given = 8'b00000000; #10;
            given = 8'b00000001; #10;
            given = 8'b00000111; #10;
            given = 8'b10110101; #10;
            given = 8'b11111111; #10;
        $finish;
    end
endmodule