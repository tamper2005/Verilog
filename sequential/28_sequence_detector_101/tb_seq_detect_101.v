`timescale 1ns/1ps
// Self-checking testbench: compares the design with a reference model
// on every clock cycle. Prints ALL TESTS PASSED or FAIL lines. Writes wave.vcd.
module tb;
  reg clk = 0, rst = 1;
  reg  x = 0;
  wire z;
  reg  [1:0] past;      // last two inputs, past[0] = most recent
  reg  [23:0] pattern = 24'b1010_1101_0100_1011_1010_0101;
  integer hits = 0;
  integer n, errors = 0;

  seq_detect_101 dut (.clk(clk), .rst(rst), .x(x), .z(z));

  always #5 clk = ~clk;              // 10 ns clock period

  // ---- reference model ----
  always @(posedge clk or posedge rst)
    if (rst) past <= 2'b00;
    else     past <= {past[0], x};

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #12 rst = 0;                     // release reset
    for (n = 0; n < 24; n = n + 1) begin
      @(negedge clk);                // check and drive away from the rising edge

      x = pattern[23 - (n % 24)];
      #1;                            // Mealy output reacts to x right away
      if (z) hits = hits + 1;
      if (!(z === (past == 2'b10 && x))) begin
        $display("FAIL cycle %0d: z=%b with x=%b after %b", n, z, x, past);
        errors = errors + 1;
      end
      $display("x=%b z=%b", x, z);
    end
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
