library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

architecture Struct of TestbedCounter is

  constant cCountBitWidth : natural := 27;

  signal Reset : std_ulogic;
  signal Count : unsigned(cCountBitWidth-1 downto 0);

begin  -- architecture Struct

  ResetReleaseIpInst : entity work.ResetReleaseIP
    port map (
      iClk         => iClk,
      inResetAsync => inKey2,
      onResetSync  => Reset);

  uCounter : entity work.Counter(Rtl)
    generic map (
      gCountBitWidth => cCountBitWidth)
    port map (
      inResetAsync => Reset,
      iClk         => iClk,
      oCountedTo   => Count);

  -- The 10 most significant bits drive the LEDs, LEDR(9) is the top bit
  LEDR <= not std_ulogic_vector(Count(cCountBitWidth-1 downto cCountBitWidth-10));

end architecture Struct;
