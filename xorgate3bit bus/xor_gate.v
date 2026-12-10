module xor_gate (
    input [2:0] a,b,
    output [2:0] y
);
    assign y=a^b;
endmodule