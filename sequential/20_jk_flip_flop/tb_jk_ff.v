`timescale 1ns/1ps
// Self-checking testbench: compares the design with a reference model
// on every clock cycle. Prints ALL TESTS PASSED or FAIL lines. Writes wave.vcd.
module tb;
  reg clk = 0, rst = 1;
  reg  j = 0, k = 0;
  wire q, qn;
  reg  m;
  integer n, errors = 0;

  jk_ff dut (.clk(clk), .rst(rst), .j(j), .k(k), .q(q), .qn(qn));

  always #5 clk = ~clk;              // 10 ns clock period

  // ---- reference model ----
  always @(posedge clk or posedge rst)
    if (rst) m <= 0;
    else case ({j, k})
      2'b01: m <= 0;
      2'b10: m <= 1;
      2'b11: m <= ~m;
      default: m <= m;
    endcase

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #12 rst = 0;                     // release reset
    for (n = 0; n < 40; n = n + 1) begin
      @(negedge clk);                // check and drive away from the rising edge
      if (!(q === m && qn === ~m)) begin
        $display("FAIL cycle %0d: q=%b expected %b", n, q, m);
        errors = errors + 1;
      end
      {j, k} = $random;
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
