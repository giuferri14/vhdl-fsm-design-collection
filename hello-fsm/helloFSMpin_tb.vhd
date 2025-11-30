library ieee;
use ieee.std_logic_1164.all;

entity helloFSMpin_tb is
end;

architecture behavior_hellopintb of helloFSMpin_tb is

component helloFSM_pin
port(clock_50 : in std_logic;
key : in std_logic_vector(3 downto 0);
slowclock_deb : out std_logic;
hex0, hex1, hex2, hex3, hex4, hex5 : out std_logic_vector(6 downto 0));
end component;

signal clock50_tb, sl_tb : std_logic;
signal key_tb : std_logic_vector(3 downto 0);
signal sc1, sc2, sc3, sc4, sc5, sc6 : std_logic_vector(6 downto 0);

begin

process
begin
clock50_tb <= '0';
wait for 10 ns;

clock50_tb <= '1';
wait for 10 ns;
end process;

process
begin

key_tb(0) <= '0';
wait for 5 ns;

key_tb(0) <= '1';
wait for 1 us;
end process;

pin_tb : helloFSM_pin port map (clock50_tb, key_tb, sl_tb, sc1, sc2, sc3, sc4, sc5, sc6);

end behavior_hellopintb;