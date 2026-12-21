// Mealy "101" detector, overlapping. States: S0 = 00, S1 = 01, S2 = 10
module seq_detect_101 (input clk, rst, x, output z);
  reg q1, q0;
  always @(posedge clk or posedge rst)
    if (rst) {q1, q0} <= 2'b00;
    else begin
      q1 <= q0 & ~x;          // S1 --0--> S2
      q0 <= x;                // any state --1--> S1
    end
  assign z = q1 & x;          // Mealy output: in S2 and x = 1
endmodule
