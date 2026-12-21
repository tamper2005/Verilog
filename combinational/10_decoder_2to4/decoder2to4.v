module decoder2to4 (input a1, a0, output y0, y1, y2, y3);
  wire a1n, a0n;
  not g1 (a1n, a1);
  not g2 (a0n, a0);
  and g3 (y0, a1n, a0n);
  and g4 (y1, a1n, a0);
  and g5 (y2, a1,  a0n);
  and g6 (y3, a1,  a0);
endmodule
