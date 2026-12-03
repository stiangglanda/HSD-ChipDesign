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

  -- Ein Prozess: Zustandsregister und Zustandsüberführung zusammen
  StateMachine : process (iClk, inResetAsync) is
  begin
    if inResetAsync = '0' then
      State <= "001";
    elsif rising_edge(iClk) then
      case State is
        when "001"  => State <= "010";
        when "010"  => State <= "100";
        when "100"  => State <= "001";
        when others => State <= "001";
      end case;
    end if;
  end process StateMachine;

  -- Ausgabe
  oState <= State;

end architecture OneProcessWithCase;