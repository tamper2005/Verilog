module parity_gen4 (input a, b, c, d, output p);
  wire t1, t2;
  xor g1 (t1, a, b);
  xor g2 (t2, c, d);
  xor g3 (p,  t1, t2);
endmodule
