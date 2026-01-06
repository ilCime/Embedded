
library ieee;
use ieee.std_logic_1164.all;

entity vecgen is
     port (a, b, cin: out std_logic);
end entity;

architecture behavior of vecgen is
begin
  process
  begin
    a <= '0'; b  <= '0'; cin <= '0'; wait for 10 ns;
    a <= '0'; b  <= '1'; cin <= '0'; wait for 10 ns;
    a <= '1'; b  <= '0'; cin <= '0'; wait for 10 ns;
    a <= '1'; b  <= '1'; cin <= '0'; wait for 10 ns;
    wait;
  end process;
end behavior;
