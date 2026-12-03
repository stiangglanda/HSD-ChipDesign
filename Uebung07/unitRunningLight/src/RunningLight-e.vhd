-------------------------------------------------------------------------------
-- Title      : Running Light (Entity)
-- Project    : Uebung 8
-- Company    : Friedrich Seebacher, Hagenberg/A, Copyright (c) 2009
-------------------------------------------------------------------------------
-- Abstract:
-- Running Light (Entity)
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity RunningLight is
  port (
    iClk         : in  std_ulogic;      -- Clock Input
    inResetAsync : in  std_ulogic;      -- Asynchronous Reset Input
    -- State Output
    oState       : out std_ulogic_vector(2 downto 0));
end RunningLight;

