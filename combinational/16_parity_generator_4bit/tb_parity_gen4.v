`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b, c, d;
  wire p;
  integer i, errors = 0;

  parity_gen4 dut (.a(a), .b(b), .c(c), .d(d), .p(p));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 16; i = i + 1) begin
      {a, b, c, d} = i;
      #10;
      if (!(p === ^{a, b, c, d})) begin
        $display("FAIL i=%0d: wrong parity", i);
        errors = errors + 1;
      end
      // with p added, the number of 1s must be even
      if (!(^{a, b, c, d, p} === 1'b0)) begin
        $display("FAIL i=%0d: total ones not even", i);
        errors = errors + 1;
      end
      $display("data=%b%b%b%b | p=%b", a, b, c, d, p);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
