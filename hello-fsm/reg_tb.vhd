library ieee;
use ieee.std_logic_1164.all;

entity reg_tb is
end;

architecture beh of reg_tb is

component reg
port (r_reg : in std_logic_vector(6 downto 0); 
clock_reg, reset_reg : in std_logic;
q_reg : out std_logic_vector(6 downto 0));
end component;

signal r_tb, q_tb : std_logic_vector(6 downto 0);
signal clock_tb, reset_tb : std_logic;

begin

r_tb <= "0000001";

process
begin

reset_tb <= '0';
wait for 5 ns;

reset_tb <= '1';
wait for 50 ns;

end process;

process
begin

clock_tb <= '0';
wait for 10 ns;

clock_tb <= '1';
wait for 10 ns;

end process;

reg_tb : reg port map (r_tb, clock_tb, reset_tb, q_tb);

end beh;