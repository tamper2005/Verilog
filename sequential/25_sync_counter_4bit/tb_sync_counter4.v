`timescale 1ns/1ps
// Self-checking testbench: compares the design with a reference model
// on every clock cycle. Prints ALL TESTS PASSED or FAIL lines. Writes wave.vcd.
module tb;
  reg clk = 0, rst = 1;
  wire [3:0] q_rtl, q_struct;
  reg  [3:0] m;
  integer n, errors = 0;

  sync_counter4        dut_rtl    (.clk(clk), .rst(rst), .q(q_rtl));
  sync_counter4_struct dut_struct (.clk(clk), .rst(rst), .q(q_struct));

  always #5 clk = ~clk;              // 10 ns clock period

  // ---- reference model ----
  always @(posedge clk or posedge rst)
    if (rst) m <= 0;
    else     m <= m + 1;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #12 rst = 0;                     // release reset
    for (n = 0; n < 20; n = n + 1) begin
      @(negedge clk);                // check and drive away from the rising edge
      if (!(q_rtl === m && q_struct === m)) begin
        $display("FAIL cycle %0d: rtl=%0d struct=%0d expected %0d", n, q_rtl, q_struct, m);
        errors = errors + 1;
      end
      $display("count = %0d", q_rtl);

    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
