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


entity acc_register is
	generic(
		BUS_WIDTH : natural := 32
	);
    Port ( 
		acc_in 		: in  std_logic_vector (BUS_WIDTH-1 downto 0);
		acc_out 	: out std_logic_vector (BUS_WIDTH-1 downto 0);
		load_acc 	: in std_logic;
		enable_acc 	: in std_logic;
		clk_in		: in std_logic
	);
end acc_register;

architecture Behavioral of acc_register is
	signal acc : std_logic_vector(BUS_WIDTH-1 downto 0) := (others => '0');
begin
	acc_out <= acc when enable_acc = '1' else
					(others => 'Z');
	
	load_acc : process(clk_in) 
	begin  
		if rising_edge(clk_in) then
			if load_acc = '1' then 
				acc <= acc_in;
			end if;
		end if;
	end process load_acc;
	
end Behavioral;

