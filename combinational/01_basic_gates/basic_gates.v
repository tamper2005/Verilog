module basic_gates (
  input  a, b,
  output y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor
);
  and  g1 (y_and,  a, b);
  or   g2 (y_or,   a, b);
  not  g3 (y_not,  a);
  nand g4 (y_nand, a, b);
  nor  g5 (y_nor,  a, b);
  xor  g6 (y_xor,  a, b);
  xnor g7 (y_xnor, a, b);
endmodule
