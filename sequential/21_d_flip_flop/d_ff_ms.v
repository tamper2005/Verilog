// Structural: master-slave D flip-flop from two d_latch instances
module d_ff_ms (input clk, d, output q, qn);
  wire clkn, qm, qmn;
  not g1 (clkn, clk);
  d_latch master (.d(d),  .en(clkn), .q(qm), .qn(qmn));
  d_latch slave  (.d(qm), .en(clk),  .q(q),  .qn(qn));
endmodule
