// RTL
module sync_counter4 (input clk, rst, output reg [3:0] q);
  always @(posedge clk or posedge rst)
    if (rst) q <= 4'd0;
    else     q <= q + 4'd1;
endmodule
