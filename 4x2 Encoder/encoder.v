module encoder (
    input [3:0] d,input en,
    output reg valid,output reg [1:0] i
);
    always @(*) begin
        valid=1'b0;
        i=2'b0;
        if (en) begin
            casez (d)
                4'b1???:
                    begin
                        i = 2'b11;
                        valid = 1'b1;
                    end
                4'b01??:
                    begin
                        i = 2'b10;
                        valid = 1'b1;
                    end
                4'b001?:
                    begin
                        i = 2'b01;
                        valid = 1'b1;
                    end
                4'b0001:
                    begin
                        i = 2'b00;
                        valid = 1'b1;
                    end
                default:
                    begin
                        i = 2'b00;
                        valid = 1'b0;
                    end
            endcase
        end
    end
endmodule