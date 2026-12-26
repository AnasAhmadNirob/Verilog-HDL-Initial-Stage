module cont (
    input [7:0] given,
    output [3:0] result
);
    function [3:0] count_ones;
        input [7:0] data;
        integer i;

        begin
            count_ones=0;

            for (i =0 ;i<8 ;i=i+1 ) begin
                count_ones=count_ones+data[i];
            end
        end
    endfunction

    assign result=count_ones(given);
endmodule