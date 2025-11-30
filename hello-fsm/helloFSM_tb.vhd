library ieee;
use ieee.std_logic_1164.all;

entity helloFSM_tb is
end;

architecture behavior_helloFSMtb of helloFSM_tb is

component helloFSM
port(clock_hFSM, reset_hFSM : in std_logic;
screen1, screen2, screen3, screen4, screen5, screen6 : out std_logic_vector(6 downto 0));
end component;

signal clock_tb, reset_tb : std_logic;
signal sc1, sc2, sc3, sc4, sc5, sc6 : std_logic_vector(6 downto 0);

begin

process
begin

clock_tb <= '0';
wait for 10 ns;

clock_tb <= '1';
wait for 10 ns;

end process;

process
begin

reset_tb <= '0';
wait for 5 ns;

reset_tb <= '1';
wait for 1 us;

end process;

helloFSM_tb : helloFSM port map (clock_tb, reset_tb, sc1, sc2, sc3, sc4, sc5, sc6);

end behavior_helloFSMtb;