module siso (
    input clk,en,rst,load,
    output q
);
    reg [3:0] r;
    assign q=r[3];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            r<=4'b0;
        end
        else if(en) begin
            r<={r[2:0],load};
        end
    end
endmodule