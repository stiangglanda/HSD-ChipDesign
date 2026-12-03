-------------------------------------------------------------------------------
-- Title      : Testbed Running Light (Architecture TwoProcessesWithCase)
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2013
-------------------------------------------------------------------------------
-- Abstract:
-- Testbed for Running Light (Architecture TwoProcessesWithCase)
-------------------------------------------------------------------------------

architecture TwoProcessesWithCase of TestbedRunningLight is
  signal Reset : std_ulogic;
  
  signal State : std_ulogic_vector(2 downto 0);

begin -- TwoProcessesWithCase
  
  ResetReleaseIpInst: entity work.ResetReleaseIP 
  port map (
    iClk         => iClk,
    inResetAsync => inKey2,
    onResetSync  => Reset
  );

  uTestbed: entity work.RunningLight(TwoProcessesWithCase)
    port map (
      iClk           => iClk,
      inResetAsync   => Reset,
      oState         => State);

    LEDR0          <= State(0);
    LEDR1          <= State(1);
    LEDR2          <= State(2);

end architecture TwoProcessesWithCase;