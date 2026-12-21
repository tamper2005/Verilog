// RTL: rising-edge D flip-flop with async reset
module d_ff (input clk, rst, d, output reg q);
  always @(posedge clk or posedge rst)
    if (rst) q <= 1'b0;
    else     q <= d;
endmodule
