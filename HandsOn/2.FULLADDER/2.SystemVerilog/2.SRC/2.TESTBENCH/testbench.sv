
`timescale 1ns/1ns

module testbench_m;

  string VCDFILE = "testbench.vcd";

  logic ia, ib, icin, isum1, icout1, isum2, icout2, isum3, icout3;

  fulladder1_m
  fulladder1 (
    .a    (     ia ),
    .b    (     ib ),
    .cin  (   icin ),
    .s    (  isum1 ),
    .cout ( icout1 )
  );

  fulladder2_m
  fulladder2 (
    .a    (     ia ),
    .b    (     ib ),
    .cin  (   icin ),
    .s    (  isum2 ),
    .cout ( icout2 )
  );

  fulladder3_m
  fulladder3 (
    .a    (     ia ),
    .b    (     ib ),
    .cin  (   icin ),
    .s    (  isum3 ),
    .cout ( icout3 )
  );

  generator_m
  generator  (
    .a    (    ia ),
    .b    (    ib ),
    .cin  (  icin )
  );

  initial begin
    $dumpfile (VCDFILE);
    $dumpvars (0, testbench_m);
  end

endmodule
