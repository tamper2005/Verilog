`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b, bin;
  wire diff, bout;
  integer i, errors = 0;

  full_subtractor dut (.a(a), .b(b), .bin(bin), .diff(diff), .bout(bout));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, bin} = i;
      #10;
      if (!(diff === (a ^ b ^ bin) && bout === ({1'b0, a} < b + bin))) begin
        $display("FAIL i=%0d: wrong diff/bout", i);
        errors = errors + 1;
      end
      $display("%b %b %b | diff=%b bout=%b", a, b, bin, diff, bout);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
