//NOT gate
module not_gate (
    input [3:0] a,
    output [3:0] y
);
    assign y=~a;
endmodule

//NAND gate
module nand_gate(
    input a,b,output y
);

assign y=~(a&b);
endmodule

//NOR gate
module nor_gate(
    input [3:0]a,b,
    output [3:0]y
);

assign y=~(a|b);
endmodule

//XNOR gate
module xnor_gate(
    input a,b,output y
);

assign y=~(a^b);
endmodule
