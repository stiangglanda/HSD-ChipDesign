architecture Rtl of Counter is

  signal Count : unsigned(gCountBitWidth-1 downto 0);

begin  -- architecture Rtl

  -- One process: register and next value together
  Counting : process (inResetAsync, iClk) is
  begin
    if inResetAsync = not('1') then
      Count <= (others => '0');
    elsif rising_edge(iClk) then
      -- Modulo wraps the counter back to 0 after the maximum
      Count <= to_unsigned((to_integer(Count) + 1) mod 2**gCountBitWidth,
                           gCountBitWidth);
    end if;
  end process Counting;

  oCountedTo <= Count;

end architecture Rtl;