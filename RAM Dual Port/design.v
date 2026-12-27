module ram_dual #(parameter AW=6,DW=8)(
    input clk,we,input [AW-1:0] wradd,radd,input [DW-1:0] din,
    output reg [DW-1:0] dout 
);
    reg [DW-1:0] mem [0:(1<<AW)-1];
    always @(posedge clk) begin
        if (we) begin
            mem[wradd]<=din;
        end
        dout<=mem[radd];
    end
endmodule