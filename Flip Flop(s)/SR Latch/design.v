//NAND SR Latch model
module SR_Latch (
    input s,r,en,
    output reg q
);
    always @(*) begin
        if (en) begin
            case ({s,r})
                2'b11: q<=q; 
                2'b10: q<=0; 
                2'b01: q<=1;  
                default: q=1'bx;
            endcase
        end
    end
endmodule