`timescale 1ns/1ps
// Self-checking testbench: compares the design with a reference model
// on every clock cycle. Prints ALL TESTS PASSED or FAIL lines. Writes wave.vcd.
module tb;
  reg clk = 0, rst = 1;
  reg  t = 0;
  wire q;
  reg  m;
  integer n, errors = 0;

  t_ff dut (.clk(clk), .rst(rst), .t(t), .q(q));

  always #5 clk = ~clk;              // 10 ns clock period

  // ---- reference model ----
  always @(posedge clk or posedge rst)
    if (rst) m <= 0;
    else if (t) m <= ~m;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #12 rst = 0;                     // release reset
    for (n = 0; n < 40; n = n + 1) begin
      @(negedge clk);                // check and drive away from the rising edge
      if (!(q === m)) begin
        $display("FAIL cycle %0d: q=%b expected %b", n, q, m);
        errors = errors + 1;
      end
      t = $random;
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
