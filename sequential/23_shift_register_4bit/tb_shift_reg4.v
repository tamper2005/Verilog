`timescale 1ns/1ps
// Self-checking testbench: compares the design with a reference model
// on every clock cycle. Prints ALL TESTS PASSED or FAIL lines. Writes wave.vcd.
module tb;
  reg clk = 0, rst = 1;
  reg  sin = 0;
  wire sout;
  wire [3:0] q;
  reg  [3:0] m;
  integer n, errors = 0;

  shift_reg4 dut (.clk(clk), .rst(rst), .sin(sin), .sout(sout), .q(q));

  always #5 clk = ~clk;              // 10 ns clock period

  // ---- reference model ----
  always @(posedge clk or posedge rst)
    if (rst) m <= 0;
    else     m <= {m[2:0], sin};

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #12 rst = 0;                     // release reset
    for (n = 0; n < 40; n = n + 1) begin
      @(negedge clk);                // check and drive away from the rising edge
      if (!(q === m && sout === m[3])) begin
        $display("FAIL cycle %0d: q=%b expected %b", n, q, m);
        errors = errors + 1;
      end
      $display("sin=%b q=%b sout=%b", sin, q, sout);
      sin = $random;
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
