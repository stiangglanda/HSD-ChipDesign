-------------------------------------------------------------------------------
-- Title      : Running Light
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2009
-------------------------------------------------------------------------------
-- Abstract:
-- Running Light realized with two processes and using case statement
-------------------------------------------------------------------------------

architecture TwoProcessesWithCase of RunningLight is
  signal State, NextState : std_ulogic_vector(2 downto 0);

begin  -- architecture TwoProcessesWithCase

  NextStateLogic : process (State) is
  begin
    case State is
      when "000"  => NextState <= "100";
      when "100"  => NextState <= "010";
      when "010"  => NextState <= "001";
      when "001"  => NextState <= "011";
      when "011"  => NextState <= "111";
      when "111"  => NextState <= "000";
      when others => NextState <= "XXX";
    end case;
  end process NextStateLogic;

  StateRegister : process (inResetAsync, iClk) is
  begin
    if inResetAsync = not('1') then
      State <= "000";
    elsif rising_edge(iClk) then
      State <= NextState;
    end if;
  end process StateRegister;

  oState <= State;

end architecture TwoProcessesWithCase;