library ieee;
use ieee.std_logic_1164.all;

entity modonehotFSM_pin is
port ( sw : in std_logic_vector(1 downto 0);
       key : in std_logic_vector(3 downto 0);
		 ledr : out std_logic_vector(9 downto 0));
		 end;
		 
architecture behavior_modonehotFSMpin of modonehotFSM_pin is 

component modonehotFSM
port( w, clk, reset : in std_logic;
      state : out std_logic_vector (8 downto 0);
      z : out std_logic);
		end component;
		
begin

modonehotFSM_pinassignment : modonehotFSM port map (sw(1), key(0), sw(0), ledr(8 downto 0), ledr(9));

end behavior_modonehotFSMpin;
