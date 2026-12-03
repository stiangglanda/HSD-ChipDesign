architecture Rtl of CounterSync is

  signal Counter : unsigned(oCountedTo'range) := 
    (others => '0');

begin

  process (iClk, inResetAsync) is
  begin
    if inResetAsync = not('1') then
      Counter <= (others => '0');
    elsif rising_edge(iClk) then
      if Counter = (gClkFrequency-1) then
        Counter <= (others => '0');
      else
        Counter <= Counter+1;
      end if;
    end if;
  end process;

  oCountedTo <= Counter;
   
end architecture Rtl;

