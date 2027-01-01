module fifo #(parameter  AW=16,DW=8 ) (
    input clk,rst,we,re,
    input [DW-1:0] din,
    output reg [DW-1:0] dout,
    output full,empty   
);
    reg [DW-1:0] mem[0:(1<<AW)-1];
    reg [AW-1:0] wptr,rptr;
    reg [AW:0] count;

    assign full=(count==(1<<AW));
    assign empty=(count==0);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            wptr<=0;
            rptr<=0;
            dout<=0;
            count<=0;
        end
        else begin
            if(we && !full) begin
                mem[wptr]<=din;

                wptr<=wptr+1'b1;
            end

            if(re && !empty) begin
                dout<=mem[rptr];

                rptr<=rptr+1'b1;
            end

            case ({we && !full, re && !empty})
                2'b01:count<= count-1'b1;
                2'b10:count<=count+1'b1;
                default: count<=count;
            endcase
        end
    end
endmodule