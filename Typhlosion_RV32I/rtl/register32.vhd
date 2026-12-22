----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:53:44 01/29/2023 
-- Design Name: 
-- Module Name:    register - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity register32 is
	generic (
		BUS_WIDTH : integer := 32
	);
    Port ( 
		data_in 	: in  STD_LOGIC_VECTOR (BUS_WIDTH-1 downto 0);
		enable 	: in  STD_LOGIC;
		store 	: in  STD_LOGIC;
		fetch 	: in  STD_LOGIC;
		clk_in 	: in  STD_LOGIC;
		data_out 	: out  STD_LOGIC_VECTOR (BUS_WIDTH-1 downto 0) := (others=>'Z')
	);
end register32;

architecture Behavioral of register32 is
	signal z : std_logic_vector(BUS_WIDTH-1 downto 0) := (others => '0');
begin

	process(data_in, enable, store, fetch, clk_in)
	begin
		if rising_edge(clk_in) then
			if enable = '1' then
				if store = '1' then
					z <= data_in;	
				elsif fetch = '1' then
					data_out <= z;
				else
					data_out <= (others => 'Z');
				end if;
			else
				data_out <= (others => 'Z');
			end if;
		end if;
	end process;
	
end Behavioral;

