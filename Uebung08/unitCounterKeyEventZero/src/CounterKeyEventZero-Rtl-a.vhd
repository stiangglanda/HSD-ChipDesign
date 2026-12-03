architecture Rtl of CounterKeyEventZero is

  signal Counter : unsigned(oCountedTo'range) := (others => '0');

begin

  process (iClk, iKey, inResetAsync) is
  begin
    if inResetAsync = not('1') then
      Counter <= (others => '0');
    elsif rising_edge(iClk) then
      Counter <= Counter+1 mod 2**gCounterBitLength;
    elsif rising_edge(iKey) then
      Counter <= (others => '0');
    end if;
  end process;

  oCountedTo <= Counter;
   
end architecture Rtl;
