module comparator1 (input a, b, output gt, eq, lt);
  wire an, bn;
  not  g1 (an, a);
  not  g2 (bn, b);
  and  g3 (gt, a, bn);
  xnor g4 (eq, a, b);
  and  g5 (lt, an, b);
endmodule
