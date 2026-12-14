module SR_ff (
    input s,r,en,clk,rst_n,
    output reg q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=1'b0;
        end
        else if(en) begin
            case ({s,r})
                2'b00: q<=q; 
                2'b01: q<=1'b0; 
                2'b10: q<=1'b1;  
                default: q<=1'bx;
            endcase
        end
    end
endmodule