-------------------------------------------------------------------------------
-- Title      : Running Light
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2009
-------------------------------------------------------------------------------
-- Abstract:
-- Running Light realized with two processes and using handmade state 
-- transitions.
-------------------------------------------------------------------------------

architecture TwoProcessesHandmade of RunningLight is
  signal State, NextState : std_ulogic_vector(2 downto 0);

begin  -- architecture TwoProcessesHandmade

  -- A = State(2), B = State(1), C = State(0)
  NextStateLogic : process (State) is
  begin
    NextState(2) <= (not State(2) and not State(1) and not State(0)) or
                    (not State(2) and     State(1) and     State(0));
    NextState(1) <= (not State(2) and State(0)) or
                    (    State(2) and not State(1));
    NextState(0) <= (not State(2) and State(0)) or
                    (not State(2) and State(1));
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

end architecture TwoProcessesHandmade;