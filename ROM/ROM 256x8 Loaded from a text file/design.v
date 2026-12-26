module rom_256x8 (
    input clk,input [7:0] add,
    output reg [7:0] data
);
    reg [7:0] mem[0:255];
    integer i;
    initial begin
        for (i =0 ;i<256 ;i=i+1 ) begin
            mem[i]=8'h0;            
        end
        
        $readmemh("rom_init.hex",mem);
    end
    
    always @(posedge clk) begin
            data<=mem[add];
        end
endmodule