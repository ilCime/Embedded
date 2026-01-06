
library ieee;
use ieee.std_logic_1164.all;

entity tb is
end entity;

architecture structure of tb is

  component fulladder is
    port (a, b,  cin:  in STD_LOGIC;
             s, cout: out STD_LOGIC);
  end component;

  component vecgen is
       port (a, b, cin: out std_logic);
  end component;

  signal ia, ib, icin, isum1, icout1, isum2, icout2, isum3, icout3 : std_logic := '0';

  for add1 : fulladder use entity work.fulladder (behavior1);
  for add2 : fulladder use entity work.fulladder (behavior2);

begin

  add1 : fulladder
            port map (a => ia, b => ib, s => isum1, cin => icin, cout => icout1);
  add2 : fulladder
            port map (a => ia, b => ib, s => isum2, cin => icin, cout => icout2);
  add3 : fulladder
            port map (a => ia, b => ib, s => isum3, cin => icin, cout => icout3);
  vec1 : vecgen
            port map (b => ib, a => ia, cin => icin);

end structure;
