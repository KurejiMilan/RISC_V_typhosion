--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   10:21:36 01/29/2023
-- Design Name:   
-- Module Name:   /home/ise/Documents/Projects/Typhlosion_RV32I/add_sub_TB.vhd
-- Project Name:  Typhlosion_RV32I
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: add_sub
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
USE ieee.numeric_std.ALL;
-- use ieee.std_logic_unsigned.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
library uvvm_util;
context uvvm_util.uvvm_util_context;

ENTITY add_sub_TB IS
END add_sub_TB;
 
ARCHITECTURE behavior OF add_sub_TB IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
   --  COMPONENT add_sub
   --  PORT(
   --       a_in : IN  std_logic_vector(31 downto 0);
   --       b_in : IN  std_logic_vector(31 downto 0);
   --       add : IN  std_logic;
   --       result : OUT  std_logic_vector(31 downto 0)
   --      );
   --  END COMPONENT;
    

   --Inputs
   signal a_in : std_logic_vector(31 downto 0) := (others => '0');
   signal b_in : std_logic_vector(31 downto 0) := (others => '0');
   signal add : std_logic := '0';

 	--Outputs
   signal result : std_logic_vector(31 downto 0);
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: entity work.add_sub PORT MAP (
          a_in => a_in,
          b_in => b_in,
          add => add,
          result => result
        );


   -- Stimulus process
   stim_proc: process
      variable v_rand : t_rand;
      variable v_a, v_b : integer;
   begin	
      v_rand.set_rand_seeds(12, 34);
      wait for 10 ns;
      add <= '1';
      -- Addition test
      for i in 0 to 31 loop
         v_a := v_rand.rand(-1000, 1000);
         v_b := v_rand.rand(-1000, 1000);
         a_in <= std_logic_vector(to_signed(v_a, 32));
         b_in <= std_logic_vector(to_signed(v_b, 32));
         wait for 10 ns;	
         check_value(result, std_logic_vector(to_signed(v_a + v_b, 32)), ERROR, "Addition check for a=" & integer'image(v_a) & ", b=" & integer'image(v_b) & ", result=" & integer'image(v_b + v_a));
      end loop;

      -- Subtraction test  
      add <= '0';
      for i in 0 to 31 loop
         v_a := v_rand.rand(-1000, 1000);
         v_b := v_rand.rand(-1000, 1000);
         a_in <= std_logic_vector(to_signed(v_a, 32));
         b_in <= std_logic_vector(to_signed(v_b, 32));
         wait for 10 ns;	
         check_value(result, std_logic_vector(to_signed(v_a - v_b, 32)), ERROR, "Subtraction check for a=" & integer'image(v_a) & ", b=" & integer'image(v_b) & ", result=" & integer'image(v_b - v_a));
      end loop;
      
      -- uvvm summary report
		report_alert_counters(FINAL);
		std.env.stop;
      wait;
   end process;

END;
