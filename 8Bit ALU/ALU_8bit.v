module ALU8 (
    input [7:0] a,b,input [2:0] sel,
    output reg [7:0] y,output reg carry,output zero
);
    always @(*) begin

        carry=1'b0;

            case (sel)
                3'd0: {carry,y}=a+b; 
                3'd1: {carry,y}=a-b; 
                3'd2: y=a|b; 
                3'd3: y=a&b; 
                3'd4: y=a^b; 
                3'd5: y=~a; 
                3'd6: y=b>>1; 
                3'd7: y=a<<1; 
                default: y=8'd0;
            endcase
    end
                assign zero=(y==8'd0);
endmodule