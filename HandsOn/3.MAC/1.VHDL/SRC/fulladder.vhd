
library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity fulladder is
  port (a, b,  cin:  in STD_LOGIC;
           s, cout: out STD_LOGIC);
end;

architecture behavior1 of fulladder is
begin
  process (a, b, cin)
    variable p, g: STD_LOGIC;
  begin
    p    := a xor   b;          -- blocking
    g    := a and   b;          -- blocking
    s    <= p xor cin;          -- nonblocking
    cout <= g or (p and cin);   -- nonblocking
  end process;
end;

architecture behavior2 of fulladder is
  signal p, g: STD_LOGIC;
begin
  process (a, b, cin)
  begin
    p    <= a xor   b;          -- nonblocking
    g    <= a and   b;          -- nonblocking
    s    <= p xor cin;          -- nonblocking
    cout <= g or (p and cin);   -- nonblocking
  end process;
end;

architecture behavior3 of fulladder is
  signal p, g: STD_LOGIC;
begin
  process (a, b, cin, p, g)
  begin
    p    <= a xor   b;          -- nonblocking
    g    <= a and   b;          -- nonblocking
    s    <= p xor cin;          -- nonblocking
    cout <= g or (p and cin);   -- nonblocking
  end process;
end;
