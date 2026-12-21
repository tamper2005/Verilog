module gray2bin (input [3:0] g, output [3:0] b);
  buf g3 (b[3], g[3]);
  xor g2 (b[2], b[3], g[2]);
  xor g1 (b[1], b[2], g[1]);
  xor g0 (b[0], b[1], g[0]);
endmodule
