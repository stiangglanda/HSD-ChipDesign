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

  -- Expected state sequence
  type aStateArray is array (natural range <>) of std_ulogic_vector(2 downto 0);
  constant cSequence : aStateArray(0 to 5) :=
    ("000", "100", "010", "001", "011", "111");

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

  -- The clock runs forever, so the simulation has to stop itself
  TestSequence : process is
  begin
    wait for 800 ns;
    assert false report "Simulation finished" severity failure;
    wait;
  end process TestSequence;

  -- Check all three architectures
  Verify : process is
  begin
    -- During reset all outputs must show 000
    wait until nResetAsync = cnActivated;
    wait for 1 ns;
    assert StateTPHM = cSequence(0)
      report "TwoProcessesHandmade: wrong state during reset"
      severity error;
    assert StateTPWC = cSequence(0)
      report "TwoProcessesWithCase: wrong state during reset"
      severity error;
    assert StateOPWC = cSequence(0)
      report "OneProcessWithCase: wrong state during reset"
      severity error;

    -- After reset, run through the sequence twice
    wait until nResetAsync = cnInactivated;
    for Round in 1 to 2 loop
      for Idx in 1 to 6 loop
        wait until rising_edge(Clk);
        wait for 1 ns;
        assert StateTPHM = cSequence(Idx mod 6)
          report "TwoProcessesHandmade: wrong state at step " & integer'image(Idx)
          severity error;
        assert StateTPWC = cSequence(Idx mod 6)
          report "TwoProcessesWithCase: wrong state at step " & integer'image(Idx)
          severity error;
        assert StateOPWC = cSequence(Idx mod 6)
          report "OneProcessWithCase: wrong state at step " & integer'image(Idx)
          severity error;
      end loop;
    end loop;

    wait;
  end process Verify;

end Bhv;