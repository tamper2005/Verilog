`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  i0, i1, i2, i3, s1, s0;
  wire y;
  integer i, errors = 0;

  mux4 dut (.i0(i0), .i1(i1), .i2(i2), .i3(i3), .s1(s1), .s0(s0), .y(y));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 64; i = i + 1) begin
      {s1, s0, i3, i2, i1, i0} = i;
      #10;
      if (!(y === (({i3, i2, i1, i0} >> {s1, s0}) & 4'b0001))) begin
        $display("FAIL i=%0d: wrong y", i);
        errors = errors + 1;
      end
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
