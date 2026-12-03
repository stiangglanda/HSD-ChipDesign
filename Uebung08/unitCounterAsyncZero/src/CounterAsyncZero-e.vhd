
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity CounterAsyncZero is

  generic(
    gClkFrequency : natural := 50E6);

  port (
    inResetAsync : in  std_ulogic;
    iClk         : in  std_ulogic;
    oCountedTo   : out unsigned(
      integer(ceil(log2(real(gClkFrequency))))-1 downto 0)
      );

end entity CounterAsyncZero;

