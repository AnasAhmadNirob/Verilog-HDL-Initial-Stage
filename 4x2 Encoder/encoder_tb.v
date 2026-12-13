`timescale 1ps/1ps
module encoder_tb;
    reg [3:0] d;
    reg en;
    wire [1:0] i;
    wire valid;

      encoder dut(.d(d),.en(en),.i(i),.valid(valid));
      initial begin
        $dumpfile("output.vcd");
        $dumpvars(0,encoder_tb);

        $monitor("d=%b  en=%b   i=%b    valid=%b    Time=%0t",
                    d,en,i,valid,$time);


            en = 0; d = 4'b0000; #10;
            en = 1; d = 4'b0001; #10;
            en = 1; d = 4'b0010; #10;
            en = 1; d = 4'b0100; #10;
            en = 1; d = 4'b1000; #10;
            en = 1; d = 4'b0110; #10;
            en = 1; d = 4'b1100; #10;
            en = 1; d = 4'b0000; #10;

        $finish;            
      end  

endmodule