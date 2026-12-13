module checker (
    input [7:0] data,input parity,
    output error
);
    assign error=~(^{data,parity});
endmodule