-------------------------------------------------------------------------------
-- Title      : Running Light
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2009
-------------------------------------------------------------------------------
-- Abstract:
-- Running Light realized with one process and using case statement
-------------------------------------------------------------------------------


architecture OneProcessWithCase of RunningLight is
  signal State : std_ulogic_vector(2 downto 0);

begin  -- architecture OneProcessWithCase

  ChangeToNextState : process (inResetAsync, iClk) is
  begin
    if inResetAsync = not('1') then
      State <= "000";
    elsif rising_edge(iClk) then
      case State is
        when "000"  => State <= "100";
        when "100"  => State <= "010";
        when "010"  => State <= "001";
        when "001"  => State <= "011";
        when "011"  => State <= "111";
        when "111"  => State <= "000";
        when others => State <= "XXX";
      end case;
    end if;
  end process ChangeToNextState;

  oState <= State;

end architecture OneProcessWithCase;