module detec_101 (
    input x,clk,rst_n,
    output y
);
    localparam s0 =2'd0,s1=2'd1,s2=2'd2;
    reg [1:0] state,next;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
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
            s2: next= x? s1:s0; 
            default: next=s0;
        endcase
    end
    assign y=(state==s2) && x;
endmodule