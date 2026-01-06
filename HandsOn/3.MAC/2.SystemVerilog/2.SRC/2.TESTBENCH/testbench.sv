
`timescale 1ns/1ns

module testbench_m;

  string VCDFILE = "testbench.vcd";

  logic ia, ib, icin, isum1, icout1, isum2, icout2, isum3, icout3;

  initial begin
    $dumpfile (VCDFILE);
    $dumpvars (0, testbench_m);
  end

endmodule
