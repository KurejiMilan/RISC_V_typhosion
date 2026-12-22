----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Milan Rai
-- 
-- Create Date:    06:02:49 01/27/2023 
-- Design Name: 
-- Module Name:    comparator_ALU - Behavioral 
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
library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;


-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity comparator_ALU is
	generic(
		REVISION_ID : natural := 1;
		BUS_WIDTH : natural := 32
	);
    Port ( 	
			A_in 		: in  STD_LOGIC_VECTOR (BUS_WIDTH-1 downto 0);
           	B_in 		: in  STD_LOGIC_VECTOR (BUS_WIDTH-1 downto 0);
			is_unsigned : in std_logic;
           	Z_out 		: out STD_LOGIC_VECTOR (BUS_WIDTH-1 downto 0)
		);
end comparator_ALU;

architecture Behavioral of comparator_ALU is
	
begin
	
	-- This was written in earlier iteration of the design, i don't remember how to came to 
	-- the conclusion that this is the best way to implement a comparator, but it works 
	-- newer iteration of the design keeps the comparator in a process block, which is more readable and easier to understand
	REV_0 : if REVISION_ID = 0 generate
		signal msb_concat : std_logic_vector(1 downto 0);
	begin
		msb_concat <= a_in(BUS_WIDTH-1) & b_in(BUS_WIDTH-1);
		
		z_out <= x"00000001" when (a_in < b_in) and (msb_concat = "11" or msb_concat = "00") and is_unsigned = '0' else
					x"00000000" when (a_in > b_in) and (msb_concat = "11" or msb_concat = "00") and is_unsigned = '0' else
					
					x"00000001" when (a_in > b_in) and (msb_concat = "10" or msb_concat = "01") and is_unsigned = '0' else
					x"00000000" when (a_in < b_in) and (msb_concat = "10" or msb_concat = "01") and is_unsigned = '0' else
					
					-- this is used for unsigned comparision only
					x"00000001" when (a_in < b_in) and is_unsigned = '1' else
					x"00000000";
	end generate;
	
	REV_1 : if REVISION_ID = 1 generate
	begin
		comp_proc : process(a_in, b_in, is_unsigned)
			variable a_var : integer;
			variable b_var : integer; 
		begin
			if is_unsigned = '1' then
				a_var := to_integer(unsigned(a_in));
				b_var := to_integer(unsigned(b_in));
			else
				a_var := to_integer(signed(a_in));
				b_var := to_integer(signed(b_in));
			end if;
			if a_var < b_var then
				z_out <= x"00000001";
			elsif a_var > b_var then
				z_out <= x"00000000";
			else
				z_out <= x"00000000";
			end if;
		end process comp_proc;
	end generate;

end Behavioral;

