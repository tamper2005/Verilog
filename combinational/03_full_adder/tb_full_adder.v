`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b, cin;
  wire sum, cout;
  integer i, errors = 0;

  full_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i;
      #10;
      if (!({cout, sum} === a + b + cin)) begin
        $display("FAIL i=%0d: wrong sum/cout", i);
        errors = errors + 1;
      end
      $display("%b %b %b | sum=%b cout=%b", a, b, cin, sum, cout);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
