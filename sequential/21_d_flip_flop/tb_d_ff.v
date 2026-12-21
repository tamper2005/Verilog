`timescale 1ns/1ps
// Self-checking testbench: compares the design with a reference model
// on every clock cycle. Prints ALL TESTS PASSED or FAIL lines. Writes wave.vcd.
module tb;
  reg clk = 0, rst = 1;
  reg  d = 0;
  wire q_rtl, q_ms, qn_ms;
  reg  m;
  integer n, errors = 0;

  d_ff    dut_rtl (.clk(clk), .rst(rst), .d(d), .q(q_rtl));
  d_ff_ms dut_ms  (.clk(clk), .d(d), .q(q_ms), .qn(qn_ms));   // no reset

  always #5 clk = ~clk;              // 10 ns clock period

  // ---- reference model ----
  always @(posedge clk or posedge rst)
    if (rst) m <= 0;
    else     m <= d;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #12 rst = 0;                     // release reset
    for (n = 0; n < 40; n = n + 1) begin
      @(negedge clk);                // check and drive away from the rising edge
      if (!(q_rtl === m)) begin
        $display("FAIL cycle %0d: RTL q=%b expected %b", n, q_rtl, m);
        errors = errors + 1;
      end
      if (n > 0)   // master-slave has no reset: valid after its first edge
      if (!(q_ms === m)) begin
        $display("FAIL cycle %0d: master-slave q=%b expected %b", n, q_ms, m);
        errors = errors + 1;
      end
      d = $random;
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
