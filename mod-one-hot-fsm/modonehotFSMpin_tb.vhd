library ieee;
use ieee.std_logic_1164.all;

entity modonehotpin_tb is
end;

architecture behavior_modonehotpintb of modonehotpin_tb is

component modonehotFSM_pin
port ( sw : in std_logic_vector(1 downto 0);
       key : in std_logic_vector(3 downto 0);
		 ledr : out std_logic_vector(9 downto 0));
		 end component;

signal sw_tb : std_logic_vector(1 downto 0);
signal key_tb : std_logic_vector(3 downto 0);
signal ledr_tb : std_logic_vector(9 downto 0);

begin

process
begin
key_tb(0) <= '0';
wait for 10 ns;

key_tb(0) <= '1';
wait for 10 ns;
end process;

process
begin
sw_tb(1) <= '1';
wait for 5 ns;

sw_tb(1) <= '0';
wait for 40 ns;

sw_tb(1) <= '1';
wait for 20 ns;

sw_tb(1) <= '0';
wait for 80 ns;

sw_tb(1) <= '1';
wait for 100 ns;
end process;

process
begin
sw_tb(0) <= '0';
wait for 10 ns;

sw_tb(0) <= '1';
wait for 1 us;

sw_tb(0) <= '0';
wait for 1 us;
end process;

pins_tb : modonehotFSM_pin port map (sw_tb, key_tb, ledr_tb);

end behavior_modonehotpintb;