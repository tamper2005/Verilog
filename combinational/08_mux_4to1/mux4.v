module mux4 (input i0, i1, i2, i3, s1, s0, output y);
  wire s1n, s0n, t0, t1, t2, t3;
  not g1 (s1n, s1);
  not g2 (s0n, s0);
  and g3 (t0, i0, s1n, s0n);
  and g4 (t1, i1, s1n, s0);
  and g5 (t2, i2, s1,  s0n);
  and g6 (t3, i3, s1,  s0);
  or  g7 (y,  t0, t1, t2, t3);
endmodule
