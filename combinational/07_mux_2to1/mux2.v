module mux2 (input i0, i1, s, output y);
  wire sn, t0, t1;
  not g1 (sn, s);
  and g2 (t0, i0, sn);
  and g3 (t1, i1, s);
  or  g4 (y,  t0, t1);
endmodule
