`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b;
  wire sum, carry;
  integer i, errors = 0;

  half_adder dut (.a(a), .b(b), .sum(sum), .carry(carry));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i;
      #10;
      if (!({carry, sum} === a + b)) begin
        $display("FAIL i=%0d: a=%b b=%b", i);
        errors = errors + 1;
      end
      $display("%b %b | sum=%b carry=%b", a, b, sum, carry);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
