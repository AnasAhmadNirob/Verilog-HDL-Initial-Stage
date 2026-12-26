module add_data (
    input [7:0] a,b,
    output [7:0] sum,output cout
);
    function [8:0] add;
        input [7:0] a,b;
        begin
            add=a+b;
        end
    endfunction

    assign {cout,sum}=add(a,b);
endmodule