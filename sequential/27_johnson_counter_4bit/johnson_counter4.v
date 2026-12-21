module johnson_counter4 (input clk, rst, output reg [3:0] q);
  always @(posedge clk or posedge rst)
    if (rst) q <= 4'b0000;
    else     q <= {q[2:0], ~q[3]};
endmodule
