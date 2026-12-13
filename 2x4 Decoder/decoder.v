module decoder (
    input [1:0] a,input en,
    output reg [3:0] i
);
    always @(*) begin
        i=4'd0;
        if (en) begin
            case (a)
                2'd0: i=4'b0001; 
                2'd1: i=4'b0010; 
                2'd2: i=4'b0100; 
                2'd3: i=4'b1000; 
                default: i=4'd0; 
            endcase
        end
    end
endmodule