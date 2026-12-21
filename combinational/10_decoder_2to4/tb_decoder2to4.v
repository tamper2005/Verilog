`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a1, a0;
  wire y0, y1, y2, y3;
  integer i, errors = 0;

  decoder2to4 dut (.a1(a1), .a0(a0), .y0(y0), .y1(y1), .y2(y2), .y3(y3));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 4; i = i + 1) begin
      {a1, a0} = i;
      #10;
      if (!({y3, y2, y1, y0} === (4'b0001 << {a1, a0}))) begin
        $display("FAIL i=%0d: wrong outputs", i);
        errors = errors + 1;
      end
      $display("a=%b%b | y3..y0=%b%b%b%b", a1, a0, y3, y2, y1, y0);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
