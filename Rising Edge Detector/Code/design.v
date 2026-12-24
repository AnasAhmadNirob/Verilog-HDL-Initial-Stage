module rising_edge (
    input clk,rst,x,
    output y
);
    localparam Low =1'b0, High =1'b1;
    reg state,next;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state<=Low;
        end
        else begin
            state<=next;
        end
    end

    always @(*) begin
        case (state)
            Low: next= x? High : Low; 
            High: next= x? High : Low; 
            default: next=Low;
        endcase
    end
    assign y=(state==Low) && x;
endmodule