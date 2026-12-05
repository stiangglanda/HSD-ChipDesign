library ieee;
use ieee.std_logic_1164.all;

entity TestbedCounter is
  port (
    iClk   : in  std_ulogic;                       -- 50 MHz clock input
    inKey2 : in  std_ulogic;                       -- Asynchronous reset input
    LEDR   : out std_ulogic_vector(9 downto 0));   -- 10 most significant bits
end entity TestbedCounter;
