module rom_16x8 (
    input [3:0] add,
    output reg [7:0] data
);
    always @(*) begin
        case (add)
            4'h0: data=8'hAF; 
            4'h1: data=8'h5A; 
            4'h2: data=8'h98; 
            4'h3: data=8'h7C; 
            default: data=8'h0;
        endcase
    end
endmodule