
`timescale 1ns/1ns

module monitor_m # ( N = 8, EXPFILE = "", OUTFILE = "" ) (
  input  logic                         clk,
  input  logic signed [ N - 1 : 0 ] result,
  output int                        errors
);

  string moduleName  = "ADDER_MONITOR";

  int fpe, fpo;
  int nRead;
  logic signed [ N - 1 : 0 ] expected;

  initial begin
    fpe = $fopen (EXPFILE, "r");
    if (!fpe) begin
      $display("%s: cannot open expected file \"%s\".\n", moduleName, EXPFILE);
      $finish;
    end
    fpo = $fopen (OUTFILE, "w");
    if (!fpo) begin
      $display("%s: cannot open output file \"%s\".\n", moduleName, OUTFILE);
      $finish;
    end
    $fwrite (fpo, "\t\tEXPECTED\t     RESULT\n");
    errors = 0;
  end

  always @(posedge clk) begin
    if ($feof (fpe)) begin
      $display("%s: File \"%s\" prematurely ended.\n", moduleName, EXPFILE);
      $finish;
    end
    nRead = $fscanf (fpe, "%d", expected);
  end

  always @(negedge clk) begin
    $fwrite (fpo, "%d %d\n", expected, result);
    if (expected != result) begin
      $display("[%0t] \"result\"; expected \"%d\" but found \"%d\".",
               $time, expected, result);
      errors++;
    end
  end

endmodule
