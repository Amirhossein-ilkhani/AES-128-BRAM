library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AES_128_Encryption is
    Port ( 
		clk        : in  STD_LOGIC;
		rst        : in  STD_LOGIC;
		Plaintext  : in  STD_LOGIC_VECTOR(127 downto 0);
		Key        : in  STD_LOGIC_VECTOR(127 downto 0);
		Ciphertext : out STD_LOGIC_VECTOR(127 downto 0);
		done       : out STD_LOGIC);
end AES_128_Encryption;

architecture Behavioral of AES_128_Encryption is

	component DataModule is
    Port ( 
		clk        : in  STD_LOGIC;
		rst        : in  STD_LOGIC;
		Enable     : in  STD_LOGIC;
		Plaintext  : in  STD_LOGIC_VECTOR(127 downto 0);
		SubKey     : in  STD_LOGIC_VECTOR(127 downto 0);
		LastRound  : in  STD_LOGIC;
		Ciphertext : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	component KeyModule is
    Port ( 
		clk    : in  STD_LOGIC;
		rst    : in  STD_LOGIC;
		Enable : in  STD_LOGIC;
		Key    : in  STD_LOGIC_VECTOR(127 downto 0);
		RC     : in  STD_LOGIC_VECTOR(  7 downto 0);
		SubKey : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	component Controller is
    Port ( 
		clk       : in  STD_LOGIC;
		rst       : in  STD_LOGIC;
		RC        : out STD_LOGIC_VECTOR(7 downto 0);
		LastRound : out STD_LOGIC;
		done      : out STD_LOGIC);
	end component;

	----------------------------
	
	signal Enable    : STD_LOGIC;
	signal LastRound : STD_LOGIC;
	signal doneInt   : STD_LOGIC;
	signal RC        : STD_LOGIC_VECTOR(  7 downto 0);
	signal SubKey    : STD_LOGIC_VECTOR(127 downto 0);
	
begin

	DataInst: DataModule
	Port map (
		clk        => clk,
		rst        => rst,
		Enable 	  => Enable,
		Plaintext  => Plaintext,
		SubKey	  => SubKey,
		LastRound  => LastRound,
		Ciphertext => Ciphertext);
		
	KeyInst: KeyModule
	Port map (
		clk        => clk,
		rst        => rst,
		Enable     => Enable,
		Key		  => Key,
		RC			  => RC,
		SubKey	  => SubKey);
		
	ContInst: Controller
	Port map (
		clk        => clk,
		rst        => rst,
		RC         => RC,
		LastRound  => LastRound,
		done       => doneInt);
	
	----------------------------
	
	Enable <= not doneInt;
	done   <= doneInt;

end Behavioral;

