module piso (
    input clk,en,rst,input [3:0] load,
    output q
);
    reg [3:0] r;
    assign q=r[3];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            r<=4'b0;
        end
        else if(en) begin
            r<=load;
        end
        else begin
            r<={r[2:0],1'b0};
        end
    end
endmodule