library ieee;
use ieee.std_logic_1164.all;

entity sample is
port (r1 : in std_logic_vector(6 downto 0);
clock_hFSM, reset_hFSM : in std_logic;
r2_deb, r3_deb, r4_deb, r5_deb, r6_deb, res_deb : out std_logic_vector(6 downto 0));
end;

architecture beh of sample is

component reg
port (r_reg : in std_logic_vector(6 downto 0); 
clock_reg, reset_reg : in std_logic;
q_reg : out std_logic_vector(6 downto 0));
end component;

signal r2, r3, r4, r5, r6, res : std_logic_vector(6 downto 0);

begin

reg1 : reg port map (r1, clock_hFSM, reset_hFSM, r2);
reg2 : reg port map (r2, clock_hFSM, reset_hFSM, r3);
reg3 : reg port map (r3, clock_hFSM, reset_hFSM, r4);
reg4 : reg port map (r4, clock_hFSM, reset_hFSM, r5);
reg5 : reg port map (r5, clock_hFSM, reset_hFSM, r6);
reg6 : reg port map (r6, clock_hFSM, reset_hFSM, res);

r2_deb <= r2;
r3_deb <= r3;
r4_deb <= r4;
r5_deb <= r5;
r6_deb <= r6;
res_deb <= res;

end beh;