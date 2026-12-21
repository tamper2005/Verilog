`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  d, s1, s0;
  wire y0, y1, y2, y3;
  integer i, errors = 0;

  demux4 dut (.d(d), .s1(s1), .s0(s0), .y0(y0), .y1(y1), .y2(y2), .y3(y3));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 8; i = i + 1) begin
      {d, s1, s0} = i;
      #10;
      if (!({y3, y2, y1, y0} === ({3'b000, d} << {s1, s0}))) begin
        $display("FAIL i=%0d: wrong outputs", i);
        errors = errors + 1;
      end
      $display("d=%b s=%b%b | y3..y0=%b%b%b%b", d, s1, s0, y3, y2, y1, y0);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
