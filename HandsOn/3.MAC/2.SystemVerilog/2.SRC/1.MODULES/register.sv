
`timescale 1ns/1ns

module register_m #( N = 8) (
   input logic clock,
   input logic reset,
   input logic [ N - 1 : 0 ]  inputVal,
  output logic [ N - 1 : 0 ] outputVal
);

  always_ff @(posedge clock) begin
    if (reset == 1) outputVal <= 'b0;
    else            outputVal <= inputVal;
  end

endmodule
