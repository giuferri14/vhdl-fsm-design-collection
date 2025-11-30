library ieee;
use ieee.std_logic_1164.all;

entity sample_tb is
end;

architecture beh of sample_tb is

component sample is
port (r1 : in std_logic_vector(6 downto 0);
clock_hFSM, reset_hFSM : in std_logic;
r2_deb, r3_deb, r4_deb, r5_deb, r6_deb, res_deb : out std_logic_vector(6 downto 0));
end component;

signal r1_tb, r2_tb, r3_tb, r4_tb, r5_tb, r6_tb, res_tb : std_logic_vector(6 downto 0);
signal clock_tb, reset_tb : std_logic;

begin

r1_tb <= "0000001";

process
begin

clock_tb <= '0';
wait for 10 ns;

clock_tb <= '1';
wait for 10 ns;

end process;

process
begin

--reset_tb <= '0';
--wait for 5 ns;

reset_tb <= '1';
wait for 1 us;

end process;

sample_tb : sample port map (r1_tb, clock_tb, reset_tb, r2_tb, r3_tb, r4_tb, r5_tb, r6_tb, res_tb);

end beh;