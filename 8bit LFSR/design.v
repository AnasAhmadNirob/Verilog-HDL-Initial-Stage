module lfsr8 (
    input clk,en,rst,
    output reg [7:0] q
);
    wire feedback=q[7]^q[5]^q[4]^q[3];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q<=8'b1;
        end
        else if(en) begin
            q={q[6:0],feedback};
        end
    end
endmodule