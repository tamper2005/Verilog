module demux4 (input d, s1, s0, output y0, y1, y2, y3);
  wire s1n, s0n;
  not g1 (s1n, s1);
  not g2 (s0n, s0);
  and g3 (y0, d, s1n, s0n);
  and g4 (y1, d, s1n, s0);
  and g5 (y2, d, s1,  s0n);
  and g6 (y3, d, s1,  s0);
endmodule
