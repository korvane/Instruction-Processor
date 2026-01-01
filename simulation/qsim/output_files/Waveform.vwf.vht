-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- *****************************************************************************
-- This file contains a Vhdl test bench with test vectors .The test vectors     
-- are exported from a vector file in the Quartus Waveform Editor and apply to  
-- the top level entity of the current Quartus project .The user can use this   
-- testbench to simulate his design using a third-party simulation tool .       
-- *****************************************************************************
-- Generated on "12/10/2025 16:28:09"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          lw15
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY lw15_vhd_vec_tst IS
END lw15_vhd_vec_tst;
ARCHITECTURE lw15_arch OF lw15_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL beeper : STD_LOGIC;
SIGNAL clk : STD_LOGIC;
SIGNAL hex0 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL hex1 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL hex2 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL LEDs : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL motors : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL rst : STD_LOGIC;
COMPONENT lw15
	PORT (
	beeper : OUT STD_LOGIC;
	clk : IN STD_LOGIC;
	hex0 : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	hex1 : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	hex2 : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	LEDs : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	motors : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
	rst : IN STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : lw15
	PORT MAP (
-- list connections between master ports and signals
	beeper => beeper,
	clk => clk,
	hex0 => hex0,
	hex1 => hex1,
	hex2 => hex2,
	LEDs => LEDs,
	motors => motors,
	rst => rst
	);

-- clk
t_prcs_clk: PROCESS
BEGIN
LOOP
	clk <= '0';
	WAIT FOR 10000 ps;
	clk <= '1';
	WAIT FOR 10000 ps;
	IF (NOW >= 1000000 ps) THEN WAIT; END IF;
END LOOP;
END PROCESS t_prcs_clk;

-- rst
t_prcs_rst: PROCESS
BEGIN
	rst <= '0';
WAIT;
END PROCESS t_prcs_rst;
END lw15_arch;
