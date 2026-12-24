module detec_1011 (
    input x,clk,rst,
    output y
);
    localparam s0=3'd0,s1=3'd1,s2=3'd2,s3=3'd3,s4=3'd4;
    reg [2:0] state,next;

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
            s0: next= x? s1 : s0; 
            s1: next= x? s1 : s2; 
            s2: next= x? s3 : s0; 
            s3: next= x? s4 : s2; 
            s4: next= x? s1 : s2; 
            default: next=s0;
        endcase
    end
    assign y=(state==s4);
endmodule