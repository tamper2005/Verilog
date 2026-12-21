`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  [3:0] b;
  wire [3:0] g;
  integer i, errors = 0;

  bin2gray dut (.b(b), .g(g));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 16; i = i + 1) begin
      b = i;
      #10;
      if (!(g === (b ^ (b >> 1)))) begin
        $display("FAIL i=%0d: wrong gray", i);
        errors = errors + 1;
      end
      $display("bin=%b | gray=%b", b, g);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
