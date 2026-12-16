`timescale 1ps/1ps

module uni_shift_rg_tb;
    reg clk,rst_n,sift_l,sift_r;
    reg [7:0] load;
    reg [1:0] mode;
    wire [7:0] q;

    uni_shift_rg DUT(.clk(clk),
                    .rst_n(rst_n),
                    .sift_l(sift_l),
                    .sift_r(sift_r),
                    .load(load),
                    .mode(mode),
                    .q(q));
        
        initial clk=1;
        always #5 clk=~clk;
        initial begin
            $dumpfile("output.vcd");
            $dumpvars(0,uni_shift_rg_tb);

            $monitor("Time=%0t rst_n=%b mode=%b load=%b sift_l=%b sift_r=%b q=%b",
              $time,rst_n,mode,load,sift_l,sift_r,q);

                rst_n=0; mode=2'b00; load=8'b00000000; sift_l=0; sift_r=0; #10;
                rst_n=1; mode=2'b11; load=8'b10110011; sift_l=0; sift_r=0; #10;
                rst_n=1; mode=2'b01; load=8'b00000000; sift_l=1; sift_r=0; #10;
                rst_n=1; mode=2'b01; load=8'b00000000; sift_l=0; sift_r=0; #10;
                rst_n=1; mode=2'b10; load=8'b00000000; sift_l=0; sift_r=1; #10;
                rst_n=1; mode=2'b10; load=8'b00000000; sift_l=0; sift_r=0; #10;
                rst_n=1; mode=2'b00; load=8'b00000000; sift_l=0; sift_r=0; #10;

            $finish;  
                
        end
endmodule