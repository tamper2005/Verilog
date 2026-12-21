`timescale 1ns/1ps
// Self-checking testbench for the gated D latch (no clock).
module tb;
  reg  d, en;
  wire q, qn;
  integer errors = 0;

  d_latch dut (.d(d), .en(en), .q(q), .qn(qn));

  task apply(input dd, input ee, input exp_q);
    begin
      d = dd; en = ee; #10;
      $display("EN=%b D=%b | Q=%b Qn=%b", en, d, q, qn);
      if (q !== exp_q || qn !== ~exp_q) begin
        $display("FAIL: expected Q=%b", exp_q);
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    apply(0, 1, 0);   // transparent: Q follows D
    apply(1, 1, 1);
    apply(0, 1, 0);
    apply(1, 1, 1);
    apply(0, 0, 1);   // EN low: Q holds 1 although D = 0
    apply(1, 0, 1);
    apply(0, 1, 0);   // transparent again
    apply(1, 0, 0);   // holds 0 although D = 1
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
