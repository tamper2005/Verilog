`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b;
  wire gt, eq, lt;
  integer i, errors = 0;

  comparator1 dut (.a(a), .b(b), .gt(gt), .eq(eq), .lt(lt));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i;
      #10;
      if (!(gt === (a > b) && eq === (a == b) && lt === (a < b))) begin
        $display("FAIL i=%0d: wrong compare", i);
        errors = errors + 1;
      end
      $display("a=%b b=%b | gt=%b eq=%b lt=%b", a, b, gt, eq, lt);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
