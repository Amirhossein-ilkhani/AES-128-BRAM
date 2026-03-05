
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SB_MC is
    Port ( 
		clk    : in  STD_LOGIC;
		en     : in  STD_LOGIC;
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		MCOut  : out STD_LOGIC_VECTOR(127 downto 0);
		SBOut  : out STD_LOGIC_VECTOR(127 downto 0));
end SB_MC;

architecture Behavioral of SB_MC is

	component TTable is
    Port ( 
		clk  : in  STD_LOGIC;
		en   : in  STD_LOGIC;
		In1  : in  STD_LOGIC_VECTOR(7  downto 0);
		In2  : in  STD_LOGIC_VECTOR(7  downto 0);
		Out1 : out STD_LOGIC_VECTOR(23 downto 0);
		Out2 : out STD_LOGIC_VECTOR(23 downto 0));
	end component;

	type TTArray is array (0 to 15) of STD_LOGIC_VECTOR(23 downto 0);
	signal TTableOut : TTArray;

	type MCArray is array (0 to 15) of STD_LOGIC_VECTOR(31 downto 0);
	signal MCTemp : MCArray;

begin

	Gen: for i in 0 to 7 generate
		TTable_Inst: TTable
		Port Map (
			clk    => clk,
			en		 => en,
			In1    => input(i*16+7   downto i*16),
			In2    => input(i*16+8+7 downto i*16+8),
			Out1   => TTableOut(15-i*2),
			Out2   => TTableOut(15-(i*2+1)));
			
		SBOut(i*16+7   downto i*16)   <= TTableOut(15-i*2)(    7 downto 0);
		SBOut(i*16+8+7 downto i*16+8) <= TTableOut(15-(i*2+1))(7 downto 0);
	end generate;		
	
	MCTemp(0) <= TTableOut(0)(15 downto 8)  & TTableOut(0)(7  downto 0)  & TTableOut(0)(7 downto 0)   & TTableOut(0)(23 downto 16);
	MCTemp(1) <= TTableOut(1)(23 downto 16) & TTableOut(1)(15 downto 8)  & TTableOut(1)(7 downto 0)   & TTableOut(1)(7  downto 0);
	MCTemp(2) <= TTableOut(2)(7  downto 0)  & TTableOut(2)(23 downto 16) & TTableOut(2)(15 downto 8)  & TTableOut(2)(7  downto 0);
	MCTemp(3) <= TTableOut(3)(7  downto 0)  & TTableOut(3)(7  downto 0)  & TTableOut(3)(23 downto 16) & TTableOut(3)(15 downto 8);

	MCTemp(4) <= TTableOut(4)(15 downto 8)  & TTableOut(4)(7  downto 0)  & TTableOut(4)(7 downto 0)   & TTableOut(4)(23 downto 16);
	MCTemp(5) <= TTableOut(5)(23 downto 16) & TTableOut(5)(15 downto 8)  & TTableOut(5)(7 downto 0)   & TTableOut(5)(7  downto 0);
	MCTemp(6) <= TTableOut(6)(7  downto 0)  & TTableOut(6)(23 downto 16) & TTableOut(6)(15 downto 8)  & TTableOut(6)(7  downto 0);
	MCTemp(7) <= TTableOut(7)(7  downto 0)  & TTableOut(7)(7  downto 0)  & TTableOut(7)(23 downto 16) & TTableOut(7)(15 downto 8);

	MCTemp(8 ) <= TTableOut(8 )(15 downto 8)  & TTableOut(8 )(7  downto 0)  & TTableOut(8 )(7 downto 0)   & TTableOut(8 )(23 downto 16);
	MCTemp(9 ) <= TTableOut(9 )(23 downto 16) & TTableOut(9 )(15 downto 8)  & TTableOut(9 )(7 downto 0)   & TTableOut(9 )(7  downto 0);
	MCTemp(10) <= TTableOut(10)(7  downto 0)  & TTableOut(10)(23 downto 16) & TTableOut(10)(15 downto 8)  & TTableOut(10)(7  downto 0);
	MCTemp(11) <= TTableOut(11)(7  downto 0)  & TTableOut(11)(7  downto 0)  & TTableOut(11)(23 downto 16) & TTableOut(11)(15 downto 8);

	MCTemp(12) <= TTableOut(12)(15 downto 8)  & TTableOut(12)(7  downto 0)  & TTableOut(12)(7 downto 0)   & TTableOut(12)(23 downto 16);
	MCTemp(13) <= TTableOut(13)(23 downto 16) & TTableOut(13)(15 downto 8)  & TTableOut(13)(7 downto 0)   & TTableOut(13)(7  downto 0);
	MCTemp(14) <= TTableOut(14)(7  downto 0)  & TTableOut(14)(23 downto 16) & TTableOut(14)(15 downto 8)  & TTableOut(14)(7  downto 0);
	MCTemp(15) <= TTableOut(15)(7  downto 0)  & TTableOut(15)(7  downto 0)  & TTableOut(15)(23 downto 16) & TTableOut(15)(15 downto 8);

	----------------
	
	MCOut <= (MCTemp(0 ) xor MCTemp(1 ) xor MCTemp(2 ) xor MCTemp(3 )) &
	         (MCTemp(4 ) xor MCTemp(5 ) xor MCTemp(6 ) xor MCTemp(7 )) &
	         (MCTemp(8 ) xor MCTemp(9 ) xor MCTemp(10) xor MCTemp(11)) &
	         (MCTemp(12) xor MCTemp(13) xor MCTemp(14) xor MCTemp(15));

end Behavioral;

