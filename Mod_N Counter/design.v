
module mod_n_cntr #(parameter N=10, W=4) (
    input clk, en, rst, m,
    output reg [W-1:0] q,
    output tc
);

    assign tc = en && (m ? (q == N-1) : (q == 0));

    always @(posedge clk or posedge rst) begin

        if (rst)
            q <= 0;

        else if (en) begin

            if (m) begin
                if (q == N-1)
                    q <= 0;
                else
                    q <= q + 1'b1;
            end

            else begin
                if (q == 0)
                    q <= N-1;
                else
                    q <= q - 1'b1;
            end

        end
    end

endmodule
