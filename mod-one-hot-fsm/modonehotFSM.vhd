library ieee;
use ieee.std_logic_1164.all;

entity modonehotFSM is
port( w, clk, reset : in std_logic;
      state : out std_logic_vector (8 downto 0);
      z : out std_logic);
		end;
		
architecture behavior_modonehotFSM of modonehotFSM is

component flipflop is
port (   d, clock, resetn  : IN  STD_LOGIC;
            q : OUT STD_LOGIC);
end component;

signal A, B, C, D, E, F, G, H, I : std_logic;
signal q_A, q_B, q_c, q_D, q_E, q_F, q_G, q_H, q_I : std_logic;

begin

A <= (q_A or q_B or q_C or q_D or q_E or q_F or q_G or q_H or q_I) xor '1';
ffA : flipflop port map(A, clk, reset, q_A); 

B <= not(w) and (q_A or q_F or q_G or q_H or q_I);
ffB : flipflop port map(B, clk, reset, q_B);

C <= not(w) and q_B;
ffC : flipflop port map(C, clk, reset, q_C);

D <= not(w) and q_C;
ffD : flipflop port map(D, clk, reset, q_D);

E <= (not(w) and q_D) or (not(w) and q_E);
ffE : flipflop port map(E, clk, reset, q_E);

F <= w and (q_A or q_B or q_C or q_D or q_E);
ffF : flipflop port map(F, clk, reset, q_F);

G <= w and q_F;
ffG : flipflop port map(G, clk, reset, q_G);

H <= w and q_G;
ffH : flipflop port map(H, clk, reset, q_H);

I <= (w and q_H) or (w and q_I);
ffI : flipflop port map(I, clk, reset, q_I);

z <= q_E or q_I;

state(0) <= q_A or reset;
state(1) <= q_B;
state(2) <= q_C;
state(3) <= q_D;
state(4) <= q_E;
state(5) <= q_F;
state(6) <= q_G;
state(7) <= q_H;
state(8) <= q_I;

end behavior_modonehotFSM;
