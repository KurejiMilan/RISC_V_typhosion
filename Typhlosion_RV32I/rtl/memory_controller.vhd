----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Milan Rai
-- 
-- Create Date:    18:52:12 12/18/2026 
-- Design Name: 
-- Module Name:    memory_controller - Behavioral 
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity memory_controller is
	generic (
		BUS_WIDTH : integer := 32
	);
	port(
		clk_locked_i 			: in std_logic;
		clk_i 					: in std_logic;
		reset_i 				: in std_logic;
		-- handshaking signals between processor and memory controller
		-- can be usefull later when working with different memory types and speeds
		address_proc_i 			: in std_logic_vector(BUS_WIDTH-1 downto 0);

		ready_proc_o 			: out std_logic;
		write_enable_i 			: in std_logic;
		data_proc_i 			: in std_logic_vector(BUS_WIDTH-1 downto 0);

		read_enable_i 			: in std_logic;
		valid_proc_o 			: out std_logic;
		data_proc_o 			: out std_logic_vector(BUS_WIDTH-1 downto 0);

		address_ram_o 			: out std_logic_vector(BUS_WIDTH-1 downto 0);
		data_ram_o 				: out std_logic_vector(BUS_WIDTH-1 downto 0);
		data_ram_i 				: in std_logic_vector(BUS_WIDTH-1 downto 0);
		wea_ram_o 				: out std_logic_vector(3 downto 0);
		reset_ram_o				: out std_logic;

		-- used to indicate that the initialization is complete
		-- should be used to enable the processor to start executing instructions
		initialization_complete : out std_logic
	);
end memory_controller;

architecture Behavioral of memory_controller is
	signal wea_ram : std_logic_vector(3 downto 0) := (others => '0');
	signal reset_ram : std_logic := '0';
	signal address_ram : std_logic_vector(BUS_WIDTH-1 downto 0) := (others => '0');
	signal data_ram_reg_o : std_logic_vector(BUS_WIDTH-1 downto 0) := (others => '0');
	signal data_proc_reg_o : std_logic_vector(BUS_WIDTH-1 downto 0) := (others => '0');

	type controller_state_type is (IDLE, INITIALIZED, READ_RAM, WRITE_RAM);
	signal controller_state : controller_state_type := IDLE;
begin

	wea_ram_o <= wea_ram;
	reset_ram_o <= reset_ram;
	address_ram_o <= address_ram;
	data_ram_o <= data_ram_reg_o;
	data_proc_o <= data_proc_reg_o;

	process(clk_locked_i, clk_i)
	begin

		if rising_edge(clk_i) then
			if reset_i = '1' then
				controller_state <= IDLE;
				valid_proc_o <= '0';
				ready_proc_o <= '0';
				initialization_complete <= '0';
			else

				-- default values for outputs
				data_proc_reg_o <= (others=>'Z');
				valid_proc_o <= '0';
				wea_ram <= "0000"; -- disable write
				ready_proc_o <= '0';

				case controller_state is
					when IDLE =>
						controller_state <= INITIALIZED;
						initialization_complete <= '0';

					when INITIALIZED =>
						initialization_complete <= '1';
						if (read_enable_i = '1') then
							controller_state <= READ_RAM;
							address_ram <= address_proc_i;
						elsif (write_enable_i = '1') then
							controller_state <= WRITE_RAM;
							address_ram <= address_proc_i;
							data_ram_reg_o <= data_proc_i;
							wea_ram <= "1111"; -- enable all 4 bytes for writing
						end if;

					when READ_RAM =>
						-- Memory read operations can be implemented 
						if read_enable_i = '1' then 
							valid_proc_o <= '1';
							data_proc_reg_o <= data_ram_i;
						else
							controller_state <= INITIALIZED;
						end if;
			
					when WRITE_RAM =>
						-- Memory write operations can be implemented
						if write_enable_i = '1' then
							ready_proc_o <= '1';
							wea_ram <= "1111"; -- enable all 4 bytes for writing
						else
							controller_state <= INITIALIZED;
						end if;
						
					when others =>
						controller_state <= IDLE;
				end case;
			end if;
		end if;

	end process;

end Behavioral;

