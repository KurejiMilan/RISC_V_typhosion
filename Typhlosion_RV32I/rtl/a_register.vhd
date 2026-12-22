----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    07:40:16 02/05/2023 
-- Design Name: 
-- Module Name:    a_register - Behavioral 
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


entity a_register is
    generic(
		BUS_WIDTH : natural := 32
	);
	port( 
		a_in : in  STD_LOGIC_VECTOR (BUS_WIDTH - 1 downto 0);
		a_out : out  STD_LOGIC_VECTOR (BUS_WIDTH - 1 downto 0);
		load_a : in  STD_LOGIC;
		clk_in : in std_logic
	);
end a_register;

architecture Behavioral of a_register is
	signal a_reg : std_logic_vector(BUS_WIDTH - 1 downto 0) := (others => '0');
begin
	a_out <= a_reg;
	process(clk_in) 
	begin 
		if rising_edge(clk_in) then
			if load_a = '1' then
				a_reg <= a_in;
			end if;
		end if;
	end process;
end Behavioral;

