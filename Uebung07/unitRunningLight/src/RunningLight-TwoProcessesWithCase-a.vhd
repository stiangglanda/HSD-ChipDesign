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

  -- Prozess 1: Zustandsüberführungsfunktion mit case statement
  NextStateLogic : process (State) is
  begin
    case State is
      when "001"  => NextState <= "010";
      when "010"  => NextState <= "100";
      when "100"  => NextState <= "001";
      when others => NextState <= "001";
    end case;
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

end architecture TwoProcessesWithCase;