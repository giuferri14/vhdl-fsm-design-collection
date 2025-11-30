library ieee;
use ieee.std_logic_1164.all;

entity onehotFSM1_tb is
end;

architecture behavior_onehotFSM1_tb of onehotFSM1_tb is

component onehotFSM1
port( w, clk, reset : in std_logic;
      state : out std_logic_vector (8 downto 0);
      z : out std_logic);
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

w_tb <= '1';
wait for 5 ns;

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

reset_tb <= '0';
wait for 10 ns;

reset_tb <= '1';
wait for 1 us;

reset_tb <= '0';
wait for 1 us;

end process;

onehotFSM1_tb : onehotFSM1 port map (w_tb, clock_tb, reset_tb, ffout_tb, z_tb);

end behavior_onehotFSM1_tb;