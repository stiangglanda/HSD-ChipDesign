library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tbCounter is
end entity tbCounter;

architecture Bhv of tbCounter is
    constant cCounterBitLength : natural := 26;
    constant cClockFreq        : natural := 50E6;
    constant cClockPeriod      : time    := 1 sec/cClockFreq;

    signal Clk         : std_ulogic := '0';
    signal nResetAsync : std_ulogic := not('1');
    signal CountedTo   : unsigned(cCounterBitLength-1 downto 0);
begin

    Clk <= not (Clk) after cClockPeriod/2;

    nResetAsync <= not('1') after 0 ns,
                   not('0') after 1 sec;

    i_Counter : entity work.Counter(Rtl)
        generic map(
            gCounterBitLength => cCounterBitLength
            )
        port map(
            inResetAsync => nResetAsync,
            iClk         => Clk,
            oCountedTo   => CountedTo
            );

end architecture Bhv;
