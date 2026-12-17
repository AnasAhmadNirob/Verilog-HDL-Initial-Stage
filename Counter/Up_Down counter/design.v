module up_dwn_cntr (
    input clk,rst_n,en,m,
    output reg [3:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=4'b0;
        end
        else if(en) begin
            q<=(m)? (q+4'b1) : (q-4'b1);
        end
    end
endmodule