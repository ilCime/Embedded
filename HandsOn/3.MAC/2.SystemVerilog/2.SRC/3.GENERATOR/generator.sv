
`timescale 1ns/1ns

module generator_m (
  output logic   a,
  output logic   b,
  output logic cin
);

  string moduleName  = "ADDER_GENERATOR";

  initial
    begin
      a = 1'b0; b = 1'b0; cin = 1'b0; #10;
      a = 1'b0; b = 1'b1; cin = 1'b0; #10;
      a = 1'b1; b = 1'b0; cin = 1'b0; #10;
      a = 1'b1; b = 1'b1; cin = 1'b0; #10;
      $finish;
    end

endmodule
