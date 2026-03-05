library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ShiftRows is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
end ShiftRows;

architecture Behavioral of ShiftRows is

	type MyArray is array (0 to 15) of integer;
	constant table : MyArray := (0, 5, 10, 15, 4, 9, 14, 3, 8, 13, 2, 7, 12, 1, 6, 11);

begin

	Gen: for i in 0 to 15 generate
		output((15-i)*8+7 downto (15-i)*8) <= input((15-table(i))*8+7 downto (15-table(i))*8);
	end generate;		

end Behavioral;

