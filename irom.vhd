--korvan nameni
--example instruction rom
--12/8/2025

library ieee;
use ieee.std_logic_1164.all;
use work.instructions.all;
entity irom is
port(address: in std_logic_vector(7 downto 0);
q: out std_logic_vector(2 downto 0));
end entity irom;

architecture mux of irom is
begin
with address select

q <= beep when B"0000_0000", -- instruction 0
displayrun when B"0000_0001", -- instruction 1
displayrun when B"0000_0010", -- instruction 2
displayrun when B"0000_0011", -- instruction 3
forward when B"0000_0100",
forward when B"0000_0101",
forward when B"0000_0110",
leftturn when B"0000_0111",
leftturn when B"0000_1000",
leftturn when B"0000_1001",
forward when B"0000_1010",
forward when B"0000_1011",
forward when B"0000_1100",
leftturn when B"0000_1101",
leftturn when B"0000_1110",
leftturn when B"0000_1111",
forward when B"0001_0000",
forward when B"0001_0001",
forward when B"0001_0010",
leftturn when B"0001_0011",
leftturn when B"0001_0100",
leftturn when B"0001_0101",
forward when B"0001_0110",
forward when B"0001_0111",
forward when B"0001_1000",
leftturn when B"0001_1001",
leftturn when B"0001_1010",
leftturn when B"0001_1011",
displayend when others; -- addresses 28 through 255

--q <= beep when B"0000_0000", -- instruction 0
--displayrun when B"0000_0001", -- instruction 1
--displayrun when B"0000_0010",
--displayrun when B"0000_0011",
--forward when B"0000_0100",
--forward when B"0000_0101",
--forward when B"0000_0110",
--forward when B"0000_0111",
--forward when B"0000_1000",
--forward when B"0000_1001",
--forward when B"0000_1010",
--forward when B"0000_1011",
--
--rightturn when B"0000_1100",
--rightturn when B"0000_1101",
--rightturn when B"0000_1110",
--rightturn when B"0000_1111",
--rightturn when B"0001_0000",
--
--forward when B"0001_0001",
--forward when B"0001_0010",
--forward when B"0001_0011",
--forward when B"0001_0100",
--forward when B"0001_0101",
--forward when B"0001_0110",
--forward when B"0001_0111",
--forward when B"0001_1000",
--displayend when others; -- addresses 28 through 255
end architecture mux;
