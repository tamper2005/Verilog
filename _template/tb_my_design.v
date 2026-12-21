`timescale 1ns/1ps
// Self-checking testbench template.
// Keep the module name "tb": the run scripts look for it.
module tb;
  reg  a, b;            // design inputs  -> reg
  wire y;               // design outputs -> wire
  integer i, errors = 0;

  my_design dut (.a(a), .b(b), .y(y));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i;
      #10;
      $display("a=%b b=%b | y=%b", a, b, y);
      if (y !== (a & b)) begin          // expected value
        $display("FAIL: a=%b b=%b y=%b", a, b, y);
        errors = errors + 1;
      end
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
