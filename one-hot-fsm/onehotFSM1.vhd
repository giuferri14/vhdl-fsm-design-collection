0library ieee;
use ieee.std_logic_1164.all;

entity onehotFSM1 is
port( w, clk, reset : in std_logic;
      state : out std_logic_vector (8 downto 0);
      z : out std_logic);
end;
		
architecture behavior_onehotFSM1 of onehotFSM1 is

component flipflop is
port ( d, clock, resetn  : in std_logic;
q : out std_logic);
end component;

signal A, B, C, D, E, F, G, H, I : std_logic;
signal q_A, q_B, q_C, q_D, q_E, q_F, q_G, q_H, q_I : std_logic;

begin

A <= (q_A or q_B or q_C or q_D or q_E or q_F or q_G or q_H or q_I) xor '1';
ffA : flipflop port map(A, clk, reset, q_A); 

B <= (q_A or q_F or q_G or q_H or q_I) and not(w);
ffB : flipflop port map(B, clk, reset, q_B);

C <= not(w) and q_B;
ffC : flipflop port map(C, clk, reset, q_C);

D <= not(w) and q_C;
ffD : flipflop port map(D, clk, reset, q_D);

E <= (q_D or q_E) and not(w);
ffE : flipflop port map(E, clk, reset, q_E);

F <= (q_A or q_B or q_C or q_D or q_E) and w;
ffF : flipflop port map(F, clk, reset, q_F);

G <= w and q_F;
ffG : flipflop port map(G, clk, reset, q_G);

H <= w and q_G;
ffH : flipflop port map(H, clk, reset, q_H);

I <= (q_H or q_I) and w;
ffI : flipflop port map(I, clk, reset, q_I);

z <= q_E or q_I;

state(0) <= A;
state(1) <= B;
state(2) <= C;
state(3) <= D;
state(4) <= E;
state(5) <= F;
state(6) <= G;
state(7) <= H;
state(8) <= I;

end behavior_onehotFSM1;
