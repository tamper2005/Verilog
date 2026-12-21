module sr_latch_nor (input s, r, output q, qn);
  nor g1 (q,  r, qn);
  nor g2 (qn, s, q);
endmodule
