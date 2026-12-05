library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Counter is

  generic (
    gCountBitWidth : natural := 27);
  port (
    inResetAsync : in  std_ulogic;
    iClk         : in  std_ulogic;
    oCountedTo   : out unsigned(gCountBitWidth-1 downto 0));

end entity Counter;