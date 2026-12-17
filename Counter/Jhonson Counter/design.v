module jhonson_cntr (
    input clk,en,rst_n,
    output reg [3:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=4'b0;
        end
        else if(en) begin
            q<={q[2:0],~q[3]};
        end
    end
endmodule