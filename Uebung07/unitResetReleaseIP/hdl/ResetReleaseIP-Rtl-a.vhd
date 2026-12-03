---------------------------------------------------------------------------
-- Title      : Reset Release IP required for Agilex 3/5 FPGAs
-- Project    : HelloDE23
-- Company    : FH OOe Hagenberg/A, Copyright (c) 2015
-------------------------------------------------------------------------------
-- Author         : Daniel Windhager,
-- Date           : 30.4.2015
-- Authors are
--              dw        : Daniel Windhager, Hagenberg
-- Revisions  : V1, 05.09.26, dw
-------------------------------------------------------------------------------

architecture Rtl of ResetReleaseIP is

  component reset_release_ip is
    port (
      ninit_done : out std_logic
    );
  end component reset_release_ip;

  signal ninit_done   : std_ulogic;
  signal nResetComb   : std_ulogic;
  signal reset_sync_n : std_ulogic_vector(1 downto 0);

begin

  ip_inst : component reset_release_ip
    port map (
      ninit_done => ninit_done
    );

  -- Either source holds the design in reset
  nResetComb <= inResetAsync and not ninit_done;

  -- Asynchronous assert, synchronous deassert
  ResetSync : process (iClk, nResetComb) is
  begin
    if nResetComb = '0' then
      reset_sync_n <= (others => '0');
    elsif rising_edge(iClk) then
      reset_sync_n <= reset_sync_n(0) & '1';
    end if;
  end process ResetSync;

  onResetSync <= reset_sync_n(1);

end Rtl;
