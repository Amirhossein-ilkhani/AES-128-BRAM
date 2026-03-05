library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RegEN is
    Generic (n : positive);
	 Port ( 
		clk : in  STD_LOGIC;
		D	 : in  STD_LOGIC_VECTOR(n-1 downto 0);
		EN  : in  STD_LOGIC;
		Q	 : out STD_LOGIC_VECTOR(n-1 downto 0));
end RegEN;

architecture Behavioral of RegEN is

begin

	reg_proc: process (clk, D, EN)
	begin
		if (rising_edge(clk) and (EN = '1')) then
			Q	<= D;
		end if;
	end process;

end Behavioral;

