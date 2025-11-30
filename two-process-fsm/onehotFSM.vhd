library ieee;
use ieee.std_logic_1164.all;

entity onehotFSM is
port( clock_FSM1, reset_FSM1, w_FSM1 : in std_logic;
z_FSM1 : out std_logic;
ffout_FSM1 : out std_logic_vector(8 downto 0));
end;

architecture behavior_onehotFSM of onehotFSM is

type state_type is (A, B, C, D, E, F, G, H, I);
signal pres_state, next_state : state_type;

begin

-- questo per assegnare l'encoding agli stati

process(pres_state, w_FSM1)
begin

case pres_state is

when A =>
if w_FSM1 = '0' then
next_state <= B;
else
next_state <= F;
end if;

when B =>
if w_FSM1 = '0' then
next_state <= C;
else
next_state <= F;
end if;

when C =>
if w_FSM1 = '0' then
next_state <= D;
else
next_state <= F;
end if;

when D =>
if w_FSM1 = '0' then
next_state <= E;
else
next_state <= F;
end if;

when E =>
if w_FSM1 = '0' then
next_state <= E;
else
next_state <= F;
end if;

when F =>
if w_FSM1 = '0' then
next_state <= B;
else
next_state <= G;
end if;

when G =>
if w_FSM1 = '0' then
next_state <= B;
else
next_state <= H;
end if;

when H =>
if w_FSM1 = '0' then
next_state <= B;
else
next_state <= I;
end if;

when I =>
if w_FSM1 = '0' then
next_state <= B;
else
next_state <= I;
end if;

end case;
end process;

-- per assegnare la logica dello stato futuro

process(reset_FSM1, clock_FSM1)

begin

if reset_FSM1 = '0' then
pres_state <= A;

elsif (clock_FSM1'event and clock_FSM1 = '1') then
pres_state <= next_state;

end if;
end process;

process(pres_state)
begin

case pres_state is
when A => ffout_FSM1 <= "000000001";
when B => ffout_FSM1 <= "000000010";
when C => ffout_FSM1 <= "000000100";
when D => ffout_FSM1 <= "000001000";
when E => ffout_FSM1 <= "000010000";
when F => ffout_FSM1 <= "000100000";
when G => ffout_FSM1 <= "001000000";
when H => ffout_FSM1 <= "010000000";
when I => ffout_FSM1 <= "100000000";
end case;

end process;

z_FSM1 <= '1' when pres_state = I or pres_state = E else '0';

end behavior_onehotFSM;