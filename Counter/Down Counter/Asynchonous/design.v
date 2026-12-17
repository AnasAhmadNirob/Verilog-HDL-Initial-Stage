module d_ff (
    input clk,en,rst_n,d,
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

module dwn_cntr (
    input clk,rst_n,en,
    output  [3:0] q
);
    d_ff ctr1(.clk(clk),.en(en),.rst_n(rst_n),.d(~q[0]),.q(q[0]));
    d_ff ctr2(.clk(q[0]),.en(en),.rst_n(rst_n),.d(~q[1]),.q(q[1]));
    d_ff ctr3(.clk(q[1]),.en(en),.rst_n(rst_n),.d(~q[2]),.q(q[2]));
    d_ff ctr4(.clk(q[2]),.en(en),.rst_n(rst_n),.d(~q[3]),.q(q[3]));
endmodule