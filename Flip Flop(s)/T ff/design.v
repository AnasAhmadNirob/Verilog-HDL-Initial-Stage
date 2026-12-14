module T_ff (
    input t,clk,en,rst_n,
    output reg q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=1'b0;
        end
        else if (en) begin
            q<=t? ~q:q;
        end
    end
endmodule