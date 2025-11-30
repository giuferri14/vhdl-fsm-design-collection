library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_clockcounterFMS is
end;

architecture behavior_tbclkcountFMS of tb_clockcounterFMS is

component clockcounterFMS
port (clock50_clk : in std_logic;
clockcount : out std_logic);
end component;

signal clock50_tb : std_logic;
signal clockcount_tb : std_logic;

begin

process
begin

clock50_tb <= '0';
wait for 20 ns;

clock50_tb <= '1';
wait for 20 ns;

end process;

clockcounter_tb : clockcounterFMS port map (clock50_tb, clockcount_tb);

end behavior_tbclkcountFMS;