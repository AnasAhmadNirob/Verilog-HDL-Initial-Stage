module traffic_light (
    input clk,rst,
    output [2:0] light 
);
    localparam [1:0] Green=2'b0,Yellow=2'd1,Red=2'd2;
    reg [1:0] state,next;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state<=Red;
        end
        else begin
            state<=next;
        end
    end

    always @ (*)begin
        case (state)
            Green: next= Yellow; 
            Yellow: next= Red; 
            Red: next= Green; 
            default: next=Red;
        endcase
    end

    assign light=(state==Green) ? 3'b001 : 
            (state== Yellow) ? 3'b010 : 3'b100;
endmodule