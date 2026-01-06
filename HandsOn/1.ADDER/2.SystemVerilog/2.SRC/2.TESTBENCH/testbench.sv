
`timescale 1ns/1ns

module testbench_m;

  string VCDFILE = "testbench.vcd";

  parameter      cp = 10;
  parameter       N = 64;
  parameter inpFile = "1.FILES/input.dat";
  parameter expFile = "1.FILES/expected.dat";
  parameter outFile = "1.FILES/output.dat";

  logic signed [ N - 1 : 0 ] add1, add2, result;
  integer errors;

  adder_m #  ( .N ( N ) )
  adder      (
    .a       (   add1 ),
    .b       (   add2 ),
    .y       ( result )
  );

  generator_m # ( .N (N), .CP (cp), .INPFILE (inpFile) )
  generator  (
    .clk     (     clk ),
    .a       (    add1 ),
    .b       (    add2 ),
    .errors  (  errors )
  );

  monitor_m # ( .N (N), .EXPFILE (expFile), .OUTFILE (outFile) )
  monitor (
    .clk     (     clk ),
    .result  (  result ),
    .errors  (  errors )
  );

  initial begin
    $dumpfile (VCDFILE);
    $dumpvars (0, testbench_m);
    #(N * cp);
    $display (" ");
    $finish;
  end

endmodule
