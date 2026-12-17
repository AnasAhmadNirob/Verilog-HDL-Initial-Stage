module d_ff (
    input clk,en,d,rst_n,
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

module ripple_cntr(
    input clk,rst_n,en,
    output [3:0] q
);
    d_ff cntr1(.clk(clk),.d(~q[0]),.rst_n(rst_n),.en(en),.q(q[0]));
    d_ff cntr2(.clk(~q[0]),.d(~q[1]),.rst_n(rst_n),.en(en),.q(q[1]));
    d_ff cntr3(.clk(~q[1]),.d(~q[2]),.rst_n(rst_n),.en(en),.q(q[2]));
    d_ff cntr4(.clk(~q[2]),.d(~q[3]),.rst_n(rst_n),.en(en),.q(q[3]));
endmodule