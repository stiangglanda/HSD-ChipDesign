library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tbCounter is
end entity tbCounter;

architecture Bhv of tbCounter is

  -- Small width so that the overflow is reached quickly
  constant cCountBitWidth : natural := 4;
  constant cClockFreq     : natural := 50E6;
  constant cClockPeriod   : time    := 1 sec / cClockFreq;
  constant cSteps         : natural := 3 * 2**cCountBitWidth;

  signal Clk         : std_ulogic := '0';
  signal nResetAsync : std_ulogic;
  signal CountedTo   : unsigned(cCountBitWidth-1 downto 0);

begin

  Clk <= not Clk after cClockPeriod / 2;

  nResetAsync <= not('1') after 0 ns,
                 not('0') after 100 ns;

  iCounter : entity work.Counter(Rtl)
    generic map (
      gCountBitWidth => cCountBitWidth)
    port map (
      inResetAsync => nResetAsync,
      iClk         => Clk,
      oCountedTo   => CountedTo);

  -- Check the counter against a reference value
  Verify : process is
    variable Expected : natural := 0;
  begin
    -- During reset the counter must be 0
    wait until nResetAsync = not('1');
    wait for 1 ns;
    assert to_integer(CountedTo) = 0
      report "Counter is not 0 during reset"
      severity error;

    -- After reset: three full runs including the overflow
    wait until nResetAsync = not('0');
    for Step in 1 to cSteps loop
      wait until rising_edge(Clk);
      wait for 1 ns;
      Expected := (Expected + 1) mod 2**cCountBitWidth;
      assert to_integer(CountedTo) = Expected
        report "Wrong count at step " & integer'image(Step)
        severity error;
    end loop;

    assert false report "Simulation finished" severity failure;
    wait;
  end process Verify;

end architecture Bhv;