
`timescale 1ns/1ns

module generator_m # ( N = 8, CP = 10, INPFILE = "" ) (
  output logic                          clk,
  output logic signed [ N - 1 : 0 ]       a,
  output logic signed [ N - 1 : 0 ]       b,
  input  int                         errors
);

  string moduleName  = "ADDER_GENERATOR";

  int fp;
  int nRead;

  initial begin
    fp = $fopen (INPFILE, "r");
    if (!fp) begin
      $display("%s: input file \"%s\"  not found.\n", moduleName, INPFILE);
      $finish;
    end
  end

  initial clk = 0;
  always #(CP / 2) clk = ~clk;

  always @(posedge clk) begin
    if ($feof (fp)) begin
      if (errors != 0)
        $display ("\n### Simulation ended with: %d errors ###\n", errors);
      else
        $display ("\n### Simulation ended with no errors ###\n");
      $finish;
    end
    nRead = $fscanf (fp, "%d %d", a, b);
  end

endmodule
