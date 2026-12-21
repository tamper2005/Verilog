module ripple_counter4 (input clk, rst, output reg [3:0] q);
  // each stage is clocked by the falling edge of the previous Q (= rising Q-bar)
  always @(posedge clk  or posedge rst) if (rst) q[0] <= 1'b0; else q[0] <= ~q[0];
  always @(negedge q[0] or posedge rst) if (rst) q[1] <= 1'b0; else q[1] <= ~q[1];
  always @(negedge q[1] or posedge rst) if (rst) q[2] <= 1'b0; else q[2] <= ~q[2];
  always @(negedge q[2] or posedge rst) if (rst) q[3] <= 1'b0; else q[3] <= ~q[3];
endmodule
