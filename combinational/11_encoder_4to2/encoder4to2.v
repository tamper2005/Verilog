module encoder4to2 (input i0, i1, i2, i3, output y1, y0);
  // i0 is implied by y1 y0 = 00; assumes exactly one input is high
  or g1 (y1, i2, i3);
  or g2 (y0, i1, i3);
endmodule
