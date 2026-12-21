module shift_reg4 (input clk, rst, sin, output sout, output reg [3:0] q);
  always @(posedge clk or posedge rst)
    if (rst) q <= 4'b0000;
    else     q <= {q[2:0], sin};   // q[0] takes sin
  assign sout = q[3];
endmodule
