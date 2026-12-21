module priority_encoder4 (input i0, i1, i2, i3, output y1, y0, v);
  wire i2n, t;
  or  g1 (y1, i3, i2);
  not g2 (i2n, i2);
  and g3 (t,  i1, i2n);
  or  g4 (y0, i3, t);
  or  g5 (v,  i0, i1, i2, i3);
endmodule
