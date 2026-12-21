`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  [3:0] bin_in;
  wire [3:0] g, b;
  integer i, errors = 0;

  // convert to Gray with a reference expression, then back with the design
  assign g = bin_in ^ (bin_in >> 1);
  gray2bin dut (.g(g), .b(b));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 16; i = i + 1) begin
      bin_in = i;
      #10;
      if (!(b === bin_in)) begin
        $display("FAIL i=%0d: wrong binary", i);
        errors = errors + 1;
      end
      $display("gray=%b | bin=%b", g, b);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
