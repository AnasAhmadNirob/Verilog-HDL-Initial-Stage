module toggle_fsm (
    input clk,rst,x,
    output y
);
    localparam OFF =1'b0, ON = 1'b1;    
    reg state,next_state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= OFF;
        end 
        else begin
            state <= next_state;
        end
    end
    always @(*) begin
            case (state)
                OFF: next_state= x? ON : OFF;
                ON: next_state= x? OFF : ON;
            endcase
        end
        assign y = (state == ON);
endmodule