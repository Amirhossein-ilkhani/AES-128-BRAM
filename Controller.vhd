library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Controller is
    Port ( 
		clk       : in  STD_LOGIC;
		rst       : in  STD_LOGIC;
		RC        : out STD_LOGIC_VECTOR(7 downto 0);
		LastRound : out STD_LOGIC;
		done      : out STD_LOGIC);
end Controller;

architecture Behavioral of Controller is

	component Mul2 is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(7 downto 0);
		output : out STD_LOGIC_VECTOR(7 downto 0));
	end component;

	component RegEN is
    Generic (n : positive);
	 Port ( 
		clk : in  STD_LOGIC;
		D	 : in  STD_LOGIC_VECTOR(n-1 downto 0);
		EN  : in  STD_LOGIC;
		Q	 : out STD_LOGIC_VECTOR(n-1 downto 0));
	end component;

	signal Enable  : STD_LOGIC;
	signal RegIn   : STD_LOGIC_VECTOR(7 downto 0);
	signal Regout  : STD_LOGIC_VECTOR(7 downto 0);
	signal Mul2Out : STD_LOGIC_VECTOR(7 downto 0);
	
begin

	RegInst: RegEN
	Generic map (n => 8)
	Port map (
		clk	=> clk,
		EN		=> Enable,
		D		=> RegIn,
		Q		=> RegOut);

	Mul2Inst: Mul2
	Port map (
		input  => RegOut,
		output => Mul2Out);
		
	RegIn     <= x"01" when (rst = '1') else Mul2Out;
	
	LastRound <= '1' when (RegOut = x"36") else '0';
	Enable    <= '0' when ((RegOut = x"36") and (rst = '0')) else '1';

	done    	 <= not Enable;
	RC        <= RegOut;

end Behavioral;

