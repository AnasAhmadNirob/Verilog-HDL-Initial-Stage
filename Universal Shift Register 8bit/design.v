module uni_shift_rg (
    input clk,rst_n,sift_l,sift_r, input [7:0] load,input [1:0] mode,
    output reg [7:0] q
    );
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q<=8'b0;
        end
        else begin
            case (mode)
                2'b00:q<=q; 
                2'b01:q<={q[6:0],sift_l}; 
                2'b10:q<={sift_r,q[7:1]}; 
                2'b11:q<=load;
            endcase
        end
    end
endmodule