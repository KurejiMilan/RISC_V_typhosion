----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Milan Rai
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


entity b_register is
	generic(
		BUS_WIDTH : natural := 32
	);
    port ( 
		b_in 	: in  STD_LOGIC_VECTOR (BUS_WIDTH - 1 downto 0);
		b_out 	: out  STD_LOGIC_VECTOR (BUS_WIDTH - 1 downto 0);
		load_b 	: in  STD_LOGIC;
		clk_b 	: in std_logic
    );
end b_register;

architecture Behavioral of b_register is
	signal b_reg : std_logic_vector(BUS_WIDTH - 1 downto 0) := (others => '0');
begin
	b_out <= b_reg;
	process(clk_b) 
	begin 
		if rising_edge(clk_b) then
			if load_b = '1' then
				b_reg <= b_in;
			end if;
		end if;
	end process;
end Behavioral;

