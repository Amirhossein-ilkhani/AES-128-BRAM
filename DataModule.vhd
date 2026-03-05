library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DataModule is
    Port ( 
		clk        : in  STD_LOGIC;
		rst        : in  STD_LOGIC;
		Enable     : in  STD_LOGIC;
		Plaintext  : in  STD_LOGIC_VECTOR(127 downto 0);
		SubKey     : in  STD_LOGIC_VECTOR(127 downto 0);
		LastRound  : in  STD_LOGIC;
		Ciphertext : out STD_LOGIC_VECTOR(127 downto 0));
end DataModule;

architecture Behavioral of DataModule is
	
	component ShiftRows is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	component SB_MC is
    Port ( 
		clk    : in  STD_LOGIC;
		en     : in  STD_LOGIC;
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		MCOut  : out STD_LOGIC_VECTOR(127 downto 0);
		SBOut  : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	signal KeyAddIn : STD_LOGIC_VECTOR(127 downto 0);
	signal SRIn     : STD_LOGIC_VECTOR(127 downto 0);
	signal SBOut    : STD_LOGIC_VECTOR(127 downto 0);
	signal SROut    : STD_LOGIC_VECTOR(127 downto 0);
	signal MCOut    : STD_LOGIC_VECTOR(127 downto 0);
	signal Feedback : STD_LOGIC_VECTOR(127 downto 0);

begin

	SRIn <= KeyAddIn xor SubKey;

	SRInst: ShiftRows
	Port map (
		input  => SRIn,
		output => SROut);

	SB_MCInst: SB_MC
	Port map (
		clk	=> clk,
		en		=> Enable,
		input => SROut,
		MCOut => MCOut,
		SBOut	=> SBOut);
				
	Feedback <= SBOut when (LastRound = '1') else MCOut;
	
	KeyAddIn <= Plaintext when (rst = '1') else Feedback;
	
	Ciphertext <= SRIn;

end Behavioral;

