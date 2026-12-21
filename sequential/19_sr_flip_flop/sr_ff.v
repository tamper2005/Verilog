module sr_ff (input clk, rst, s, r, output reg q, output qn);
  assign qn = ~q;
  always @(posedge clk or posedge rst)
    if (rst) q <= 1'b0;
    else case ({s, r})
      2'b00: q <= q;      // hold
      2'b01: q <= 1'b0;   // reset
      2'b10: q <= 1'b1;   // set
      2'b11: q <= 1'bx;   // invalid
    endcase
endmodule
