library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Function_g is
    Port ( 
		clk    : in  STD_LOGIC;
		en     : in  STD_LOGIC;
		input  : in  STD_LOGIC_VECTOR(31 downto 0);
		RC     : in  STD_LOGIC_VECTOR( 7 downto 0);
		output : out STD_LOGIC_VECTOR(31 downto 0));
end Function_g;

architecture Behavioral of Function_g is
	
	component TTable is
    Port ( 
		clk  : in  STD_LOGIC;
		en   : in  STD_LOGIC;
		In1  : in  STD_LOGIC_VECTOR(7  downto 0);
		In2  : in  STD_LOGIC_VECTOR(7  downto 0);
		Out1 : out STD_LOGIC_VECTOR(23 downto 0);
		Out2 : out STD_LOGIC_VECTOR(23 downto 0));
	end component;

	signal V0, V1, V2, V3 : STD_LOGIC_VECTOR( 7 downto 0);
	signal X0, X1, X2, X3 : STD_LOGIC_VECTOR( 7 downto 0);
	signal O0, O1, O2, O3 : STD_LOGIC_VECTOR( 7 downto 0);
	signal TempX0         : STD_LOGIC_VECTOR(23 downto 0);
	signal TempX1         : STD_LOGIC_VECTOR(23 downto 0);
	signal TempX2         : STD_LOGIC_VECTOR(23 downto 0);
	signal TempX3         : STD_LOGIC_VECTOR(23 downto 0);

begin

	V0 <= input(31 downto 24);
	V1 <= input(23 downto 16);
	V2 <= input(15 downto  8);
	V3 <= input( 7 downto  0);
		
	TT_Inst0: TTable
	Port map (
		clk  => clk,
		en   => en,
		In1  => V0,
		In2  => V1,
		Out1 => TempX0,
		Out2 => TempX1);
		
	TT_Inst1: TTable
	Port map (
		clk  => clk,
		en   => en,
		In1  => V2,
		In2  => V3,
		Out1 => TempX2,
		Out2 => TempX3);		

	X0 <= TempX0(7 downto 0);
	X1 <= TempX1(7 downto 0);
	X2 <= TempX2(7 downto 0);
	X3 <= TempX3(7 downto 0);

	-------------------------------
	
	O0 <= X1 xor RC;
	O1 <= X2;
	O2 <= X3;
	O3 <= X0;
	
	output <= O0 & O1 & O2 & O3;

end Behavioral;

