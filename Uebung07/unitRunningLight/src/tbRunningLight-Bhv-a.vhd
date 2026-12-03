-------------------------------------------------------------------------------
-- Title      : Testbench Running Lights 
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2009
-------------------------------------------------------------------------------
-- Abstract:
-- Testbench to verify all three different architectures of RunningLight.
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use work.Global.all;

architecture Bhv of tbRunningLight is

  signal Clk          : std_ulogic := '0';
  signal nResetAsync  : std_ulogic;
  signal StateTPHM    : std_ulogic_vector(2 downto 0);
  signal StateTPWC    : std_ulogic_vector(2 downto 0);
  signal StateOPWC    : std_ulogic_vector(2 downto 0);

  -- ################################################
  -- Extend if necessary!
  -- ################################################

begin

  uRunningLightTPHM: entity work.RunningLight(TwoProcessesHandmade)
    port map (
      iClk           => Clk,
      inResetAsync   => nResetAsync,
      oState         => StateTPHM);

  uRunningLightTPWC: entity work.RunningLight(TwoProcessesWithCase)
    port map (
      iClk           => Clk,
      inResetAsync   => nResetAsync,
      oState         => StateTPWC);

  uRunningLightOPWC: entity work.RunningLight(OneProcessWithCase)
    port map (
      iClk           => Clk,
      inResetAsync   => nResetAsync,
      oState         => StateOPWC);

  Clk <= not Clk after 20 ns;

  nResetAsync <= cnInactivated after 0 ns,
                 cnActivated   after 100 ns,
                 cnInactivated after 200 ns;

  -- ################################################
  -- This is your part, insert your source code here!
  -- ################################################

  TestSequence : process is
  begin

    -- ################################################
    -- This is your part, insert your source code here!
    -- Don't forget the automatic stop mechanism (abort
    -- at the end of the simulation).
    -- ################################################
    
  end process TestSequence;


  -- ################################################
  -- Verify StateTPHM, StateTPWC, StateOPWC.
  -- ################################################


end Bhv;
