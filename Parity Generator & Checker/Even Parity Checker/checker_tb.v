`timescale 1ps/1ps
module checker_tb;

reg [7:0] data;
reg parity;
wire error;

checker dut(.data(data),.parity(parity),.error(error));

    initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,checker_tb);

        $monitor("data=%b   parity=%b   error=%b    Time=%0t",data,parity,error,$time);

            // Correct parity
            data = 8'b00000000; parity = 0; #10;
            data = 8'b00000001; parity = 1; #10;
            data = 8'b11110000; parity = 0; #10;

            // Incorrect parity
            data = 8'b00000001; parity = 0; #10;
            data = 8'b11110000; parity = 1; #10;
        $finish;
    end

endmodule