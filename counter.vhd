--korvan nameni
--8-bit saturating up counter
--12/8/2025

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity counter is
port(
clr, clk: in std_logic; --??
q: out std_logic_vector(7 downto 0)
);
end entity counter;
architecture moore of counter is
signal d,int_q: integer range 0 to 255;
begin
-- next-state logic: saturating 8-bit binary counter (mod-256)
-- working with integers: use numbers and inequalities
d <= int_q + 1 when int_q < 255 else 255;

-- register process
-- synchronous reset
process(all)
begin
if rising_edge(clk) then
	if clr = '1' then
		int_q <= 0;
	else
		int_q <= d;
	end if;
end if;
end process;
-- output logic: instructor provided – do not modify this statement
-- drive internal integer signal int_q to output port as voltages
-- move internal integer to an 8-bit unsigned number line (clarify type)
-- cast the unsigned number to an. 8-bit voltage std_logic_vector
q <= std_logic_vector(to_unsigned(int_q,8));
end architecture moore;
