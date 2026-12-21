module half_subtractor (input a, b, output diff, borrow);
  wire an;
  xor g1 (diff,   a, b);
  not g2 (an,     a);
  and g3 (borrow, an, b);
endmodule
