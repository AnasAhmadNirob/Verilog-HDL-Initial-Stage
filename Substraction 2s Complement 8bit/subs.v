module subs8 (
    input [7:0] a,b,
    output [7:0] diff,output borrow
);
   wire y;
   assign {y,diff}=a+(~b)+1'b1;
   assign borrow=~y;
endmodule