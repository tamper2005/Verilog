`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b;
  wire diff, borrow;
  integer i, errors = 0;

  half_subtractor dut (.a(a), .b(b), .diff(diff), .borrow(borrow));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i;
      #10;
      if (!(diff === (a ^ b) && borrow === (~a & b))) begin
        $display("FAIL i=%0d: wrong diff/borrow", i);
        errors = errors + 1;
      end
      $display("%b %b | diff=%b borrow=%b", a, b, diff, borrow);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
