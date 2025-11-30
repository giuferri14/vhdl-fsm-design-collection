library ieee;
use ieee.std_logic_1164.all;

entity reg is
port (r_reg : in std_logic_vector(6 downto 0); 
clock_reg, reset_reg : in std_logic;
q_reg : out std_logic_vector(6 downto 0));
end;

architecture behavior_reg of reg is

begin

process (clock_reg, reset_reg)

begin

if (reset_reg = '0') then -- quando il reset è attivo 
q_reg <= (others => '0'); -- vengono assegnati a zero tutti i bit del segnale q

elsif (clock_reg'event and clock_reg = '1') then -- quando il clock inizia a cambiare (event) e ha valore uno allora
q_reg <= r_reg; -- il registro passa in uscita il valore in ingresso
end if;

end process;

end behavior_reg;