`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  i0, i1, i2, i3;
  wire y1, y0, v;
  integer i, errors = 0;

  priority_encoder4 dut (.i0(i0), .i1(i1), .i2(i2), .i3(i3), .y1(y1), .y0(y0), .v(v));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 16; i = i + 1) begin
      {i3, i2, i1, i0} = i;
      #10;
      if (!(v === (i0 | i1 | i2 | i3))) begin
        $display("FAIL i=%0d: wrong valid", i);
        errors = errors + 1;
      end
      if (v)
      if (!({y1, y0} === (i3 ? 2'd3 : i2 ? 2'd2 : i1 ? 2'd1 : 2'd0))) begin
        $display("FAIL i=%0d: wrong code", i);
        errors = errors + 1;
      end
      $display("i3..i0=%b%b%b%b | y=%b%b v=%b", i3, i2, i1, i0, y1, y0, v);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
