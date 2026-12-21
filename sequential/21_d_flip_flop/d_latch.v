module d_latch (input d, en, output q, qn);
  wire dn, s_n, r_n;
  not  g1 (dn,  d);
  nand g2 (s_n, d,  en);
  nand g3 (r_n, dn, en);
  nand g4 (q,   s_n, qn);
  nand g5 (qn,  r_n, q);
endmodule
