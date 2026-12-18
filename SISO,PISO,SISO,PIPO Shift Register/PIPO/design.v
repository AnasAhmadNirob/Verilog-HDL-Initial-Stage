module pipo (
    input clk,rst,en,input [3:0] load,
    output reg [3:0] q
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q<=4'b0;
        end
        else if(en) begin
            q<=load;
        end
    end
endmodule