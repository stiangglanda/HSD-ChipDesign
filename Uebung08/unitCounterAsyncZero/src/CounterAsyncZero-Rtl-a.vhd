
architecture Rtl of CounterAsyncZero is

  signal Counter : unsigned(oCountedTo'range) := 
    (others => '0');

begin

  process (iClk, inResetAsync, Counter) is
  begin
    if inResetAsync = not('1') 
    or to_integer(Counter)=gClkFrequency+1 then
      Counter <= (others => '0');
    elsif rising_edge(iClk) then
      Counter <= Counter+1;
    end if;
  end process;

  oCountedTo <= Counter;
   
end architecture Rtl;

