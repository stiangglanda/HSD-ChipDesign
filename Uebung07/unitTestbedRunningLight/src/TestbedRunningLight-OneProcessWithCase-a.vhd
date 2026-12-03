-------------------------------------------------------------------------------
-- Title      : Testbed Running Light (Architecture OneProcessWithCase)
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2013
-------------------------------------------------------------------------------
-- Abstract:
-- Testbed for Running Light (Architecture OneProcessWithCase)
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

architecture OneProcessWithCase of TestbedRunningLight is
  signal Reset : std_ulogic;

  signal State : std_ulogic_vector(2 downto 0);
begin -- OneProcessWithCase
  
  ResetReleaseIpInst: entity work.ResetReleaseIP 
  port map (
    iClk         => iClk,
    inResetAsync => inKey2,
    onResetSync  => Reset
  );

  uTestbed: entity work.RunningLight(OneProcessWithCase)
    port map (
      iClk           => iClk,
      inResetAsync   => Reset,
      oState         => State);

    LEDR0          <= not State(0);
    LEDR1          <= not State(1);
    LEDR2          <= not State(2);
    

end architecture OneProcessWithCase;