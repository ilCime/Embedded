
`timescale 1ns/1ns

module adder_m #( N = 8) (
   input logic signed [ N - 1 : 0 ] add1,
   input logic signed [ N - 1 : 0 ] add2,
  output logic signed [ N - 1 : 0 ]  sum,
  output logic                       ovf
);

  always_comb begin
    ovf = 0;
    sum = add1 + add2;
    if (((add1 > 0) && (add2 > 0) && (sum < 0)) ||
        ((add1 < 0) && (add2 < 0) && (sum > 0))) ovf = 1;
  end

endmodule
