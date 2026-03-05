library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity KeyModule is
    Port ( 
		clk    : in  STD_LOGIC;
		rst    : in  STD_LOGIC;
		Enable : in  STD_LOGIC;
		Key    : in  STD_LOGIC_VECTOR(127 downto 0);
		RC     : in  STD_LOGIC_VECTOR(  7 downto 0);
		SubKey : out STD_LOGIC_VECTOR(127 downto 0));
end KeyModule;

architecture Behavioral of KeyModule is
	
	component KeySchedule is
    Port ( 
		clk    : in  STD_LOGIC;
		en     : in  STD_LOGIC;
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		W3_pre : in  STD_LOGIC_VECTOR( 31 downto 0);
		RC     : in  STD_LOGIC_VECTOR(  7 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
	end component;	

	component RegEN is
    Generic (n : positive);
	 Port ( 
		clk : in  STD_LOGIC;
		D	 : in  STD_LOGIC_VECTOR(n-1 downto 0);
		EN  : in  STD_LOGIC;
		Q	 : out STD_LOGIC_VECTOR(n-1 downto 0));
	end component;

	signal RegIn  : STD_LOGIC_VECTOR(127 downto 0);
	signal RegOut : STD_LOGIC_VECTOR(127 downto 0);
	signal KSOut  : STD_LOGIC_VECTOR(127 downto 0);

begin

	RegInst: RegEN
	Generic map (n => 128)
	Port map (
		clk	=> clk,
		EN		=> Enable,
		D		=> RegIn,
		Q		=> RegOut);
	
	KS_Inst: KeySchedule
	Port map (
		clk    => clk,
		en     => Enable,
		input  => RegOut,
		W3_pre => RegIn(31 downto 0),
		RC		 => RC,
		output => KSOut);
	
	----------------------------

	RegIn  <= Key when (rst = '1') else KSOut;
	
	SubKey <= RegIn;

end Behavioral;

