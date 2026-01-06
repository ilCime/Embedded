
`timescale 1ns/1ns

module adder_m # ( N = 16 ) (
  input  logic signed [ N - 1 : 0 ] a,
  input  logic signed [ N - 1 : 0 ] b,
  output logic signed [ N - 1 : 0 ] y
);
  always_comb begin
    y = a + b;
  end
endmodule
