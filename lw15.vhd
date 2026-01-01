--korvan nameni
--top file entity
--12/8/2025
library ieee;
use ieee.std_logic_1164.all;

entity lw15 is 
port(
rst, clk : in std_logic;
hex2, hex1, hex0, LEDs : out std_logic_vector(7 downto 0);
motors : out std_logic_vector(3 downto 0);
beeper : out std_logic
);
end;

architecture struct of lw15 is
signal count : std_logic_vector(7 downto 0);
signal q : std_logic_vector(2 downto 0);
begin
--inputs to counter
cntr: entity work.counter port map(clr => rst, clk => clk, q => count);

--counter to leds
LEDs <= count;

--counter to rom
irom : entity work.irom port map(address => count, q => q);

--rom to decoder
decode : entity work.idecode port map(instruction => q, hex2 => hex2, hex1 => hex1, hex0 => hex0, beeper => beeper, motors => motors);

end;