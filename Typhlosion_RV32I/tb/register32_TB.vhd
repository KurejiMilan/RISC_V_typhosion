--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   08:46:53 01/31/2023
-- Design Name:   
-- Module Name:   /home/ise/Documents/Projects/Typhlosion_RV32I/register32_TB.vhd
-- Project Name:  Typhlosion_RV32I
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: register32
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY register32_TB IS
END register32_TB;
 
ARCHITECTURE behavior OF register32_TB IS 
 
   -- Component Declaration for the Unit Under Test (UUT)
    
   --Inputs
   signal data_in : std_logic_vector(31 downto 0) := (others => '0');
   signal enable : std_logic := '0';
   signal store : std_logic := '0';
   signal fetch : std_logic := '0';
   signal clk_in : std_logic := '0';
 	--Outputs
   signal data_out : std_logic_vector(31 downto 0);

   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: entity work.register32 PORT MAP (
          data_in => data_in,
          enable => enable,
          store => store,
          fetch => fetch,
          clk_in => clk_in,
          data_out => data_out
        );

   
   clk_in <= not clk_in after clk_period/2;

   -- Stimulus process
   stim_proc: process
   begin		
      data_in <= x"a01f8021";
      wait for rising_edge(clk_in);
		enable <= '1';
		wait for rising_edge(clk_in);
		store <= '1';
		wait for rising_edge(clk_in);
		store <= '0';
		wait for rising_edge(clk_in);
		enable <= '0';
		wait for rising_edge(clk_in);
		fetch <= '1';
		wait for rising_edge(clk_in);
		enable <= '1';
		wait for rising_edge(clk_in);
		enable <= '0';
		wait for rising_edge(clk_in);
      wait;
   end process;

END;
