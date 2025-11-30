library ieee;
use ieee.std_logic_1164.all;

entity onehotFSM_pins is
port( key : in std_logic_vector(3 downto 0);
sw : in std_logic_vector(1 downto 0);
ledr : out std_logic_vector(9 downto 0));
end;

architecture behavior_onehotFSM_pins of onehotFSM_pins is

component onehotFSM
port( clock_FSM1, reset_FSM1, w_FSM1 : in std_logic;
z_FSM1 : out std_logic;
ffout_FSM1 : out std_logic_vector(8 downto 0));
end component;

begin

onehot_pinassignment : onehotFSM port map (key(0), sw(0), sw(1), ledr(9), ledr(8 downto 0));

end behavior_onehotFSM_pins;