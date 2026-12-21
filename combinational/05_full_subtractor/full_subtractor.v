module full_subtractor (input a, b, bin, output diff, bout);
  wire n1, n1n, an, t1, t2;
  xor g1 (n1,   a, b);
  xor g2 (diff, n1, bin);
  not g3 (n1n,  n1);
  and g4 (t1,   n1n, bin);
  not g5 (an,   a);
  and g6 (t2,   an, b);
  or  g7 (bout, t1, t2);
endmodule
