module sequence_detector (
    input clk,rst,x,
    output z
);
    localparam s0=2'd0,s1=2'd1,s2=2'd2,s3=2'd3;
    reg [1:0] state,next;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state<=s0;
        end
        else begin
            state<=next;
        end
    end

    always @(*) begin
        case (state)
            s0: next= x? s1:s0;
            s1: next= x? s1:s2;
            s2: next= x? s3:s0;
            s3: next= x? s1:s2;
            default: next= s0;
        endcase
    end
    assign z=(state==s3);
endmodule