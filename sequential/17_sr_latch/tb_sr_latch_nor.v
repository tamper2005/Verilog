`timescale 1ns/1ps
// Self-checking testbench for the NOR SR latch (no clock).
module tb;
  reg  s, r;
  wire q, qn;
  integer errors = 0;

  sr_latch_nor dut (.s(s), .r(r), .q(q), .qn(qn));

  task apply(input ss, input rr, input exp_q, input [8*8:1] name);
    begin
      s = ss; r = rr; #10;
      $display("S=%b R=%b | Q=%b Qn=%b  (%0s)", s, r, q, qn, name);
      if (q !== exp_q || qn !== ~exp_q) begin
        $display("FAIL: %0s expected Q=%b", name, exp_q);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    apply(0, 1, 0, "reset");
    apply(0, 0, 0, "hold");
    apply(1, 0, 1, "set");
    apply(0, 0, 1, "hold");
    apply(0, 1, 0, "reset");
    apply(0, 0, 0, "hold");
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
