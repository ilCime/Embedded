
library ieee;
use ieee.std_logic_1164.all;

entity tb is
end entity;

architecture structure of tb is

  constant TBN : natural := 64;

  component adder is
    generic (  N : natural := 8);
       port (a, b:  in std_logic_vector ((N - 1) downto 0);
                y: out std_logic_vector ((N - 1) downto 0));
  end component;

  component vecgen is
    generic (N : natural := 8);
       port (a, b: out std_logic_vector ((N - 1) downto 0);
                y:  in std_logic_vector ((N - 1) downto 0));
  end component;

  signal ia, ib, iy : std_logic_vector ((TBN - 1) downto 0) := (others => '0');

  for vec1 : vecgen use entity work.vecgen (behaviorF);

begin

  add1 : adder
         generic map (N => TBN)
            port map (y => iy, b => ib, a => ia);
  vec1 : vecgen
         generic map (N => TBN)
            port map (b => ib, a => ia, y => iy);

end structure;
