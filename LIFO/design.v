module lifo #(parameter AW =16, DW=8) (
    input clk,rst,push,pop,input [DW-1:0] din,
    output [DW-1:0] top,output full,empty
);
    
    reg [DW-1:0] mem[0:(1<<AW)-1];
    reg [AW:0] sp;

    assign full=(sp==(1<<AW));
    assign empty=(sp==0);
    assign top= empty ? {DW{1'b0}} : mem[sp-1];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sp<=0;
        end
            else if(push && !full) begin
                mem[sp[AW-1:0]]<=din;

                sp<=sp+1'b1;
            end
            else if(pop && !empty) begin
                sp<=sp-1'b1;
            end
        end
endmodule