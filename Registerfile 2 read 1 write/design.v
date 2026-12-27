module reg_file (
    input clk,we,input [2:0] waddr,raddr1,raddr2,input [7:0] din,
    output [7:0] dout1,dout2
);
    reg [7:0] register [1:7];

        //asynchronous read:
        assign dout1=(raddr1==0) ? 8'b0 : register[raddr1];
        assign dout2=(raddr2==0) ? 8'b0 : register[raddr2];

    always @(posedge clk) begin

        if (we && waddr!=0) begin
            register[waddr]<=din;
        end
/*
    synchronous read:
        dout1<=(raddr1==0) ? 8'b0 : register[raddr1];
        dout2<=(raddr2==0) ? 8'b0 : register[raddr2];

*/
    end
endmodule