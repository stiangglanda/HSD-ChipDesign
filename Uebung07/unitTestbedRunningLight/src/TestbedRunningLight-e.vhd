-------------------------------------------------------------------------------
-- Title      : Testbed Running Light (Entity)
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2013
-------------------------------------------------------------------------------
-- Abstract:
-- Testbed for Running Light (Entity)
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity TestbedRunningLight is
  port (
    iClk          : in  std_ulogic;   -- Clock Input (Single Step)
    inKey2        : in  std_ulogic;   -- Asynchronous Reset Input
    LEDR0         : out std_ulogic;   -- oState0 (LEDR0)
    LEDR1         : out std_ulogic;   -- oState1 (LEDR1)
    LEDR2         : out std_ulogic    -- oState2 (LEDR2)
  );
end TestbedRunningLight;
