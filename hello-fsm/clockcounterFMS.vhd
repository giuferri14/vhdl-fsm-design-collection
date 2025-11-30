library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clockcounterFMS is
port (clock50_clk : in std_logic;
clockcount : out std_logic);
end;

architecture behavior_clockcounterFMS of clockcounterFMS is

signal limit : unsigned(27 downto 0) := (others => '0'); -- deve raggiungere 50mln
signal insidecount : std_logic := '0';
signal resetclockcount : std_logic := '0';

begin

process(clock50_clk)
begin

if (clock50_clk'event and clock50_clk = '1') then
limit <= limit + 1;

-- 1100 0100 1001 0000 0000 0000 12 mln ca
-- 0000 0000 0000 0011 1110 1000
-- 

if limit = "0010000101100000111011000000" then
insidecount <= not(insidecount);
limit <= (others => '0');
-- resetclockcount <= '1';
end if;
end if;

clockcount <= insidecount;

end process;

end behavior_clockcounterFMS;