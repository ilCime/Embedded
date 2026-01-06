
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.finish;
use std.textio.all;

entity vecgen is
  generic (N : natural := 8);
     port (a, b: out std_logic_vector ((N - 1) downto 0);
              y:  in std_logic_vector ((N - 1) downto 0));
end entity;



architecture behaviorH of vecgen is
  signal ia, ib : signed ((N - 1) downto 0) := to_signed (0, N);
begin
  process
  begin
    ia <=  to_signed ( 3, N); ib <=  to_signed ( 2, N); wait for 10 ns;
    ia <=  to_signed (-3, N); ib <=  to_signed (-2, N); wait for 10 ns;
    ia <=  to_signed ( 7, N); ib <=  to_signed ( 3, N); wait for 10 ns;
    ia <=  to_signed ( 7, N); ib <=  to_signed (-3, N); wait for 10 ns;
    wait;
  end process;
  a <= std_logic_vector (ia); b <= std_logic_vector (ib);
end behaviorH;



architecture behaviorF of vecgen is
  file     inFile  : text;
  file     outFile : text;
  constant ckhp    : time   := 5 ns;
  constant ifn     : string := "FILES/INPUTS/input.data";
  constant ofN     : string := "FILES/OUTPUTS/output.data";
  signal ia, ib    : signed ((N - 1) downto 0) := to_signed (0, N);
  signal clk       : std_logic;
begin
  rstP : process
         begin
           file_open (inFile,  ifn, read_mode);
           file_open (outFile, ofn, write_mode);
           wait;
         end process;
  clkP : process
           variable clkTmp  : std_logic := '0';
         begin
           clkTmp := not clkTmp;
           clk <= clkTmp;
           wait for ckhp;
         end process;
  stim : process (clk)
           variable inLine      : line;
           variable outLine     : line;
           variable rflag       : boolean;
           variable ra, rb, re  : integer;
         begin
           if (clk'event and clk = '1') then
             if (endfile (inFile)) then
               file_close (inFile);
               file_close (outFile);
               finish;
             end if;
             readline (inFile, inLine);
             read (inLine, ra, rflag);
             read (inLine, rb, rflag);
             read (inLine, re, rflag);
             a <= std_logic_vector (to_signed (ra, a'length));
             b <= std_logic_vector (to_signed (rb, b'length));
           elsif (clk'event AND clk = '0') then
             write (outLine, ra); write (outLine, string'(" "));
             write (outLine, rb); write (outLine, string'(" "));
             write (outLine, to_integer (signed (y)));
             writeline (outFile, outLine);
           end if;
         end process;
end behaviorF;
