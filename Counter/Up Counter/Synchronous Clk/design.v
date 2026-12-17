module up_cntr (
    input clk,rst_n,en,
    output reg [3:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=4'd0;
        end
        else if(en) begin
            q<=q+4'b1;
        end
    end
endmodule