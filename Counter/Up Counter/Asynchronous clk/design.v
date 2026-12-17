module d_ff (
    input clk,d,en,rst_n,
    output reg q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=1'b0;
        end
        else if(en) begin
            q<=d;
        end
    end
endmodule

module up_ctr(
    input clk,en,rst_n,
    output [3:0] q
);
    d_ff ctr1(.clk(clk),.d(~q[0]),.en(en),.rst_n(rst_n),.q(q[0]));
    d_ff ctr2(.clk(~q[0]),.d(~q[1]),.en(en),.rst_n(rst_n),.q(q[1]));
    d_ff ctr3(.clk(~q[1]),.d(~q[2]),.en(en),.rst_n(rst_n),.q(q[2]));
    d_ff ctr4(.clk(~q[2]),.d(~q[3]),.en(en),.rst_n(rst_n),.q(q[3]));
endmodule