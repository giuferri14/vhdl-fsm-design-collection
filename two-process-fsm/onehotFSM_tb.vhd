library ieee;
use ieee.std_logic_1164.all;

entity onehotFSM_tb is
end;

architecture behavior_onehotFSM_tb of onehotFSM_tb is

component onehotFSM
port( clock_FSM1, reset_FSM1, w_FSM1 : in std_logic;
z_FSM1 : out std_logic;
ffout_FSM1 : out std_logic_vector(8 downto 0));
end component;

signal clock_tb, reset_tb, w_tb, z_tb : std_logic;
signal ffout_tb : std_logic_vector(8 downto 0);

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

w_tb <= '0';
wait for 40 ns;

w_tb <= '1';
wait for 20 ns;

w_tb <= '0';
wait for 80 ns;

w_tb <= '1';
wait for 100 ns;

end process;


process
begin

reset_tb <= '1';
wait for 1 us;

reset_tb <= '0';
wait for 1 us;

end process;

onehotFSM_tb : onehotFSM port map (clock_tb, reset_tb, w_tb, z_tb, ffout_tb);

end behavior_onehotFSM_tb;