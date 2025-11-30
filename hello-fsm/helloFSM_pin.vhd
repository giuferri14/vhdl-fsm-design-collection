library ieee;
use ieee.std_logic_1164.all;

entity helloFSM_pin is
port(clock_50 : in std_logic;
key : in std_logic_vector(3 downto 0);
slowclock_deb : out std_logic;
hex0, hex1, hex2, hex3, hex4, hex5 : out std_logic_vector(6 downto 0));
end;

architecture behavior_helloFSMpin of helloFSM_pin is

component clockcounterFMS
port (clock50_clk : in std_logic;
clockcount : out std_logic);
end component;

component helloFSM
port(clock_hFSM, reset_hFSM : in std_logic;
screen1, screen2, screen3, screen4, screen5, screen6 : out std_logic_vector(6 downto 0));
end component;

signal slowclock : std_logic;

begin

from_clock50_to_slowclock : clockcounterFMS port map (clock_50, slowclock);

slowclock_deb <= slowclock;

FSM : helloFSM port map (slowclock, key(0), hex0, hex1, hex2, hex3, hex4, hex5);

end behavior_helloFSMpin;