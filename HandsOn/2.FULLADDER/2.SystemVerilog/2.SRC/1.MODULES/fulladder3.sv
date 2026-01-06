
`timescale 1ns/1ns

module fulladder3_m (
  input  logic    a,
  input  logic    b,
  input  logic  cin,
  output logic    s,
  output logic cout
);

logic p, g;

  always @(a, b, cin, p, g) begin
    p    <=      a ^    b; // nonblocking
    g    <=      a &    b; // nonblocking
    s    <=      p ^  cin; // nonblocking
    cout <= g | (p & cin); // nonblocking
  end
endmodule
