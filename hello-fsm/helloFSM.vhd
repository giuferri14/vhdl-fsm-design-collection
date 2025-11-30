library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity helloFSM is
port(clock_hFSM, reset_hFSM : in std_logic;
screen1, screen2, screen3, screen4, screen5, screen6 : out std_logic_vector(6 downto 0));
end;

architecture behavior_helloFSM of helloFSM is

component reg
port (r_reg : in std_logic_vector(6 downto 0); 
clock_reg, reset_reg : in std_logic;
q_reg : out std_logic_vector(6 downto 0));
end component;

type state_type is (state1, state2, state3, state4, state5, state6);
signal present_state, next_state : state_type;
signal reg1, reg2, reg3, reg4, reg5, reg6, res : std_logic_vector(6 downto 0);
signal count : integer range 0 to 7;

begin

-- fa ruotare il valore della prima variabile che dev'essere immessa
process(present_state)
begin
case present_state is
when state1 => reg1 <= "1111111"; -- blank
when state2 => reg1 <= "0001001"; -- h
when state3 => reg1 <= "0000010"; -- e
when state4 => reg1 <= "1000111"; -- l
when state5 => reg1 <= "1000111"; -- l
when state6 => reg1 <= "1000000"; -- o
end case;
end process;

-- fa ruotare gli stati
process(present_state)
begin

case present_state is

when state1 =>
next_state <= state2;

when state2 =>
next_state <= state3;

when state3 =>
next_state <= state4;

when state4 =>
next_state <= state5;

when state5 =>
next_state <= state6;

when state6 =>
next_state <= state1;

end case;
end process;


process(clock_hFSM, reset_hFSM)
begin

if reset_hFSM = '0' then
present_state <= state1;
count <= 0;
screen1 <= "1000000"; -- o
screen2 <= "1000111"; -- l
screen3 <= "1000111"; -- l
screen4 <= "0000010"; -- e
screen5 <= "0001001"; -- h
screen6 <= "1111111"; -- blank

elsif (clock_hFSM'event and clock_hFSM = '1') then
present_state <= next_state;

if (count < 5) then
count <= count + 1;
screen1 <= "1000000"; -- o
screen2 <= "1000111"; -- l
screen3 <= "1000111"; -- l
screen4 <= "0000010"; -- e
screen5 <= "0001001"; -- h
screen6 <= "1111111"; -- blank

else
screen1 <= reg1;
screen2 <= reg2;
screen3 <= reg3;
screen4 <= reg4;
screen5 <= reg5;
screen6 <= reg6;

end if;
end if;
end process;

-- pipeline di registri
register1 : reg port map (reg1, clock_hFSM, reset_hFSM, reg2);
register2 : reg port map (reg2, clock_hFSM, reset_hFSM, reg3);
register3 : reg port map (reg3, clock_hFSM, reset_hFSM, reg4);
register4 : reg port map (reg4, clock_hFSM, reset_hFSM, reg5);
register5 : reg port map (reg5, clock_hFSM, reset_hFSM, reg6);

end behavior_helloFSM;
