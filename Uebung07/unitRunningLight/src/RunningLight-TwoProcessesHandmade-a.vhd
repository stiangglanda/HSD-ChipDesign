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

  -- Prozess 1: Zustandsüberführungsfunktion (Logikgleichungen aus dem KV-Diagramm)
  NextStateLogic : process (State) is
  begin
    NextState(0) <= State(2);
    NextState(1) <= State(0);
    NextState(2) <= State(1);
  end process NextStateLogic;

  -- Prozess 2: Zustandsregister mit asynchronem Reset
  StateRegister : process (iClk, inResetAsync) is
  begin
    if inResetAsync = '0' then
      State <= "001";
    elsif rising_edge(iClk) then
      State <= NextState;
    end if;
  end process StateRegister;

  -- Ausgabe
  oState <= State;

end architecture TwoProcessesHandmade;