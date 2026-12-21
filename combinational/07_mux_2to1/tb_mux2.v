`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  i0, i1, s;
  wire y;
  integer i, errors = 0;

  mux2 dut (.i0(i0), .i1(i1), .s(s), .y(y));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 8; i = i + 1) begin
      {s, i1, i0} = i;
      #10;
      if (!(y === (s ? i1 : i0))) begin
        $display("FAIL i=%0d: wrong y", i);
        errors = errors + 1;
      end
      $display("s=%b i1=%b i0=%b | y=%b", s, i1, i0, y);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
