
`timescale 1ns/1ns

module fulladder1_m (
  input  logic    a,
  input  logic    b,
  input  logic  cin,
  output logic    s,
  output logic cout
);

logic p, g;

  always_comb begin
    p     =      a ^    b; // blocking
    g     =      a &    b; // blocking
    s     =      p ^  cin; // blocking
    cout  = g | (p & cin); // blocking
  end
endmodule
