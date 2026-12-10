module demux4 (
    input a,input [1:0] sel,
    output reg [3:0] y
);
    always @(*) begin
        y=4'd0;
        y[sel]=a;

    end
endmodule