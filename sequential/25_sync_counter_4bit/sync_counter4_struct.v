// Structural, matching the gate-level schematic (uses t_ff)
module sync_counter4_struct (input clk, rst, output [3:0] q);
  wire t2, t3;
  and g1 (t2, q[0], q[1]);
  and g2 (t3, t2,   q[2]);
  t_ff f0 (.clk(clk), .rst(rst), .t(1'b1), .q(q[0]));
  t_ff f1 (.clk(clk), .rst(rst), .t(q[0]), .q(q[1]));
  t_ff f2 (.clk(clk), .rst(rst), .t(t2),   .q(q[2]));
  t_ff f3 (.clk(clk), .rst(rst), .t(t3),   .q(q[3]));
endmodule
