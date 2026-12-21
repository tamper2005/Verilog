`timescale 1ns/1ps
// Self-checking testbench: tries every input combination.
// Prints ALL TESTS PASSED or a FAIL line per mismatch. Writes wave.vcd.
module tb;
  reg  a, b;
  wire y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor;
  integer i, errors = 0;

  basic_gates dut (.a(a), .b(b), .y_and(y_and), .y_or(y_or), .y_not(y_not),
                   .y_nand(y_nand), .y_nor(y_nor), .y_xor(y_xor), .y_xnor(y_xnor));

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i;
      #10;
      if (!(y_and  === (a & b))) begin
        $display("FAIL i=%0d: AND", i);
        errors = errors + 1;
      end
      if (!(y_or   === (a | b))) begin
        $display("FAIL i=%0d: OR", i);
        errors = errors + 1;
      end
      if (!(y_not  === ~a)) begin
        $display("FAIL i=%0d: NOT", i);
        errors = errors + 1;
      end
      if (!(y_nand === ~(a & b))) begin
        $display("FAIL i=%0d: NAND", i);
        errors = errors + 1;
      end
      if (!(y_nor  === ~(a | b))) begin
        $display("FAIL i=%0d: NOR", i);
        errors = errors + 1;
      end
      if (!(y_xor  === (a ^ b))) begin
        $display("FAIL i=%0d: XOR", i);
        errors = errors + 1;
      end
      if (!(y_xnor === ~(a ^ b))) begin
        $display("FAIL i=%0d: XNOR", i);
        errors = errors + 1;
      end
      $display("a=%b b=%b | and=%b or=%b not=%b nand=%b nor=%b xor=%b xnor=%b",
               a, b, y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
