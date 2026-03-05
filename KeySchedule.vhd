library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity KeySchedule is
    Port ( 
		clk    : in  STD_LOGIC;
		en     : in  STD_LOGIC;
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		W3_pre : in  STD_LOGIC_VECTOR( 31 downto 0);
		RC     : in  STD_LOGIC_VECTOR(  7 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
end KeySchedule;

architecture Behavioral of KeySchedule is
	
	component Function_g is
    Port ( 
		clk    : in  STD_LOGIC;
		en     : in  STD_LOGIC;
		input  : in  STD_LOGIC_VECTOR(31 downto 0);
		RC     : in  STD_LOGIC_VECTOR( 7 downto 0);
		output : out STD_LOGIC_VECTOR(31 downto 0));
	end component;

	signal W0, W1, W2, W3 : STD_LOGIC_VECTOR(31 downto 0);
	signal W4, W5, W6, W7 : STD_LOGIC_VECTOR(31 downto 0);
	signal gOut           : STD_LOGIC_VECTOR(31 downto 0);

begin

	W0 <= input(127 downto 96);
	W1 <= input( 95 downto 64);
	W2 <= input( 63 downto 32);
	W3 <= input( 31 downto  0);

	Func_g_Inst: Function_g
	Port map (clk, en, W3_pre, RC, gOut);
	
	W4 <= gOut xor W0;	
	W5 <= W4   xor W1;
	W6 <= W5   xor W2;
	W7 <= W6   xor W3;
		
	output <= W4 & W5 & W6 & W7;

end Behavioral;

