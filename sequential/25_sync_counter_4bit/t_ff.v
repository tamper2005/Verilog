module t_ff (input clk, rst, t, output reg q);
  always @(posedge clk or posedge rst)
    if (rst)    q <= 1'b0;
    else if (t) q <= ~q;
endmodule
