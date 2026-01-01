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

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

-- DATE "12/10/2025 16:28:11"

-- 
-- Device: Altera 10M50DAF484C7G Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	lw15 IS
    PORT (
	rst : IN std_logic;
	clk : IN std_logic;
	hex2 : OUT std_logic_vector(7 DOWNTO 0);
	hex1 : OUT std_logic_vector(7 DOWNTO 0);
	hex0 : OUT std_logic_vector(7 DOWNTO 0);
	LEDs : OUT std_logic_vector(7 DOWNTO 0);
	motors : OUT std_logic_vector(3 DOWNTO 0);
	beeper : OUT std_logic
	);
END lw15;

ARCHITECTURE structure OF lw15 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_hex2 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex1 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_hex0 : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_LEDs : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_motors : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_beeper : std_logic;
SIGNAL \hex2[0]~output_o\ : std_logic;
SIGNAL \hex2[1]~output_o\ : std_logic;
SIGNAL \hex2[2]~output_o\ : std_logic;
SIGNAL \hex2[3]~output_o\ : std_logic;
SIGNAL \hex2[4]~output_o\ : std_logic;
SIGNAL \hex2[5]~output_o\ : std_logic;
SIGNAL \hex2[6]~output_o\ : std_logic;
SIGNAL \hex2[7]~output_o\ : std_logic;
SIGNAL \hex1[0]~output_o\ : std_logic;
SIGNAL \hex1[1]~output_o\ : std_logic;
SIGNAL \hex1[2]~output_o\ : std_logic;
SIGNAL \hex1[3]~output_o\ : std_logic;
SIGNAL \hex1[4]~output_o\ : std_logic;
SIGNAL \hex1[5]~output_o\ : std_logic;
SIGNAL \hex1[6]~output_o\ : std_logic;
SIGNAL \hex1[7]~output_o\ : std_logic;
SIGNAL \hex0[0]~output_o\ : std_logic;
SIGNAL \hex0[1]~output_o\ : std_logic;
SIGNAL \hex0[2]~output_o\ : std_logic;
SIGNAL \hex0[3]~output_o\ : std_logic;
SIGNAL \hex0[4]~output_o\ : std_logic;
SIGNAL \hex0[5]~output_o\ : std_logic;
SIGNAL \hex0[6]~output_o\ : std_logic;
SIGNAL \hex0[7]~output_o\ : std_logic;
SIGNAL \LEDs[0]~output_o\ : std_logic;
SIGNAL \LEDs[1]~output_o\ : std_logic;
SIGNAL \LEDs[2]~output_o\ : std_logic;
SIGNAL \LEDs[3]~output_o\ : std_logic;
SIGNAL \LEDs[4]~output_o\ : std_logic;
SIGNAL \LEDs[5]~output_o\ : std_logic;
SIGNAL \LEDs[6]~output_o\ : std_logic;
SIGNAL \LEDs[7]~output_o\ : std_logic;
SIGNAL \motors[0]~output_o\ : std_logic;
SIGNAL \motors[1]~output_o\ : std_logic;
SIGNAL \motors[2]~output_o\ : std_logic;
SIGNAL \motors[3]~output_o\ : std_logic;
SIGNAL \beeper~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \cntr|int_q[0]~8_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \rst~_wirecell_combout\ : std_logic;
SIGNAL \cntr|int_q[3]~15\ : std_logic;
SIGNAL \cntr|int_q[4]~16_combout\ : std_logic;
SIGNAL \cntr|LessThan0~0_combout\ : std_logic;
SIGNAL \cntr|int_q[4]~17\ : std_logic;
SIGNAL \cntr|int_q[5]~18_combout\ : std_logic;
SIGNAL \cntr|int_q[5]~19\ : std_logic;
SIGNAL \cntr|int_q[6]~21_combout\ : std_logic;
SIGNAL \cntr|int_q[6]~22\ : std_logic;
SIGNAL \cntr|int_q[7]~23_combout\ : std_logic;
SIGNAL \cntr|LessThan0~1_combout\ : std_logic;
SIGNAL \cntr|int_q[7]~20_combout\ : std_logic;
SIGNAL \cntr|int_q[0]~9\ : std_logic;
SIGNAL \cntr|int_q[1]~10_combout\ : std_logic;
SIGNAL \cntr|int_q[1]~11\ : std_logic;
SIGNAL \cntr|int_q[2]~12_combout\ : std_logic;
SIGNAL \cntr|int_q[2]~13\ : std_logic;
SIGNAL \cntr|int_q[3]~14_combout\ : std_logic;
SIGNAL \decode|Mux4~3_combout\ : std_logic;
SIGNAL \decode|Mux4~12_combout\ : std_logic;
SIGNAL \irom|Mux0~0_combout\ : std_logic;
SIGNAL \irom|Mux1~0_combout\ : std_logic;
SIGNAL \irom|Mux1~1_combout\ : std_logic;
SIGNAL \irom|Mux1~2_combout\ : std_logic;
SIGNAL \decode|Mux2~2_combout\ : std_logic;
SIGNAL \decode|Mux17~0_combout\ : std_logic;
SIGNAL \irom|Mux2~0_combout\ : std_logic;
SIGNAL \decode|Mux17~1_combout\ : std_logic;
SIGNAL \decode|Mux7~0_combout\ : std_logic;
SIGNAL \decode|Mux18~2_combout\ : std_logic;
SIGNAL \decode|Mux17~2_combout\ : std_logic;
SIGNAL \decode|Mux0~2_combout\ : std_logic;
SIGNAL \decode|Mux15~0_combout\ : std_logic;
SIGNAL \decode|Mux14~0_combout\ : std_logic;
SIGNAL \cntr|int_q\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \decode|ALT_INV_Mux0~2_combout\ : std_logic;
SIGNAL \decode|ALT_INV_Mux4~12_combout\ : std_logic;
SIGNAL \decode|ALT_INV_Mux18~2_combout\ : std_logic;
SIGNAL \decode|ALT_INV_Mux7~0_combout\ : std_logic;

BEGIN

ww_rst <= rst;
ww_clk <= clk;
hex2 <= ww_hex2;
hex1 <= ww_hex1;
hex0 <= ww_hex0;
LEDs <= ww_LEDs;
motors <= ww_motors;
beeper <= ww_beeper;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\decode|ALT_INV_Mux0~2_combout\ <= NOT \decode|Mux0~2_combout\;
\decode|ALT_INV_Mux4~12_combout\ <= NOT \decode|Mux4~12_combout\;
\decode|ALT_INV_Mux18~2_combout\ <= NOT \decode|Mux18~2_combout\;
\decode|ALT_INV_Mux7~0_combout\ <= NOT \decode|Mux7~0_combout\;

\hex2[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux4~12_combout\,
	devoe => ww_devoe,
	o => \hex2[0]~output_o\);

\hex2[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex2[1]~output_o\);

\hex2[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex2[2]~output_o\);

\hex2[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux4~12_combout\,
	devoe => ww_devoe,
	o => \hex2[3]~output_o\);

\hex2[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex2[4]~output_o\);

\hex2[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux4~12_combout\,
	devoe => ww_devoe,
	o => \hex2[5]~output_o\);

\hex2[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex2[6]~output_o\);

\hex2[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex2[7]~output_o\);

\hex1[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex1[0]~output_o\);

\hex1[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex1[1]~output_o\);

\hex1[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex1[2]~output_o\);

\hex1[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux7~0_combout\,
	devoe => ww_devoe,
	o => \hex1[3]~output_o\);

\hex1[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex1[4]~output_o\);

\hex1[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex1[5]~output_o\);

\hex1[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux4~12_combout\,
	devoe => ww_devoe,
	o => \hex1[6]~output_o\);

\hex1[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex1[7]~output_o\);

\hex0[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex0[0]~output_o\);

\hex0[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux4~12_combout\,
	devoe => ww_devoe,
	o => \hex0[1]~output_o\);

\hex0[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex0[2]~output_o\);

\hex0[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux4~12_combout\,
	devoe => ww_devoe,
	o => \hex0[3]~output_o\);

\hex0[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex0[4]~output_o\);

\hex0[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex0[5]~output_o\);

\hex0[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux2~2_combout\,
	devoe => ww_devoe,
	o => \hex0[6]~output_o\);

\hex0[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \hex0[7]~output_o\);

\LEDs[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(0),
	devoe => ww_devoe,
	o => \LEDs[0]~output_o\);

\LEDs[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(1),
	devoe => ww_devoe,
	o => \LEDs[1]~output_o\);

\LEDs[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(2),
	devoe => ww_devoe,
	o => \LEDs[2]~output_o\);

\LEDs[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(3),
	devoe => ww_devoe,
	o => \LEDs[3]~output_o\);

\LEDs[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(4),
	devoe => ww_devoe,
	o => \LEDs[4]~output_o\);

\LEDs[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(5),
	devoe => ww_devoe,
	o => \LEDs[5]~output_o\);

\LEDs[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(6),
	devoe => ww_devoe,
	o => \LEDs[6]~output_o\);

\LEDs[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cntr|int_q\(7),
	devoe => ww_devoe,
	o => \LEDs[7]~output_o\);

\motors[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux18~2_combout\,
	devoe => ww_devoe,
	o => \motors[0]~output_o\);

\motors[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux17~2_combout\,
	devoe => ww_devoe,
	o => \motors[1]~output_o\);

\motors[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|ALT_INV_Mux0~2_combout\,
	devoe => ww_devoe,
	o => \motors[2]~output_o\);

\motors[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux15~0_combout\,
	devoe => ww_devoe,
	o => \motors[3]~output_o\);

\beeper~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \decode|Mux14~0_combout\,
	devoe => ww_devoe,
	o => \beeper~output_o\);

\clk~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

\cntr|int_q[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[0]~8_combout\ = \cntr|int_q\(0) $ (VCC)
-- \cntr|int_q[0]~9\ = CARRY(\cntr|int_q\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(0),
	datad => VCC,
	combout => \cntr|int_q[0]~8_combout\,
	cout => \cntr|int_q[0]~9\);

\rst~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

\rst~_wirecell\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rst~_wirecell_combout\ = !\rst~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	combout => \rst~_wirecell_combout\);

\cntr|int_q[3]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[3]~14_combout\ = (\cntr|int_q\(3) & (!\cntr|int_q[2]~13\)) # (!\cntr|int_q\(3) & ((\cntr|int_q[2]~13\) # (GND)))
-- \cntr|int_q[3]~15\ = CARRY((!\cntr|int_q[2]~13\) # (!\cntr|int_q\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(3),
	datad => VCC,
	cin => \cntr|int_q[2]~13\,
	combout => \cntr|int_q[3]~14_combout\,
	cout => \cntr|int_q[3]~15\);

\cntr|int_q[4]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[4]~16_combout\ = (\cntr|int_q\(4) & (\cntr|int_q[3]~15\ $ (GND))) # (!\cntr|int_q\(4) & (!\cntr|int_q[3]~15\ & VCC))
-- \cntr|int_q[4]~17\ = CARRY((\cntr|int_q\(4) & !\cntr|int_q[3]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(4),
	datad => VCC,
	cin => \cntr|int_q[3]~15\,
	combout => \cntr|int_q[4]~16_combout\,
	cout => \cntr|int_q[4]~17\);

\cntr|int_q[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[4]~16_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(4));

\cntr|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|LessThan0~0_combout\ = (((!\cntr|int_q\(4)) # (!\cntr|int_q\(2))) # (!\cntr|int_q\(1))) # (!\cntr|int_q\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(0),
	datab => \cntr|int_q\(1),
	datac => \cntr|int_q\(2),
	datad => \cntr|int_q\(4),
	combout => \cntr|LessThan0~0_combout\);

\cntr|int_q[5]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[5]~18_combout\ = (\cntr|int_q\(5) & (!\cntr|int_q[4]~17\)) # (!\cntr|int_q\(5) & ((\cntr|int_q[4]~17\) # (GND)))
-- \cntr|int_q[5]~19\ = CARRY((!\cntr|int_q[4]~17\) # (!\cntr|int_q\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(5),
	datad => VCC,
	cin => \cntr|int_q[4]~17\,
	combout => \cntr|int_q[5]~18_combout\,
	cout => \cntr|int_q[5]~19\);

\cntr|int_q[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[5]~18_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(5));

\cntr|int_q[6]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[6]~21_combout\ = (\cntr|int_q\(6) & (\cntr|int_q[5]~19\ $ (GND))) # (!\cntr|int_q\(6) & (!\cntr|int_q[5]~19\ & VCC))
-- \cntr|int_q[6]~22\ = CARRY((\cntr|int_q\(6) & !\cntr|int_q[5]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(6),
	datad => VCC,
	cin => \cntr|int_q[5]~19\,
	combout => \cntr|int_q[6]~21_combout\,
	cout => \cntr|int_q[6]~22\);

\cntr|int_q[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[6]~21_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(6));

\cntr|int_q[7]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[7]~23_combout\ = \cntr|int_q\(7) $ (\cntr|int_q[6]~22\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(7),
	cin => \cntr|int_q[6]~22\,
	combout => \cntr|int_q[7]~23_combout\);

\cntr|int_q[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[7]~23_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(7));

\cntr|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|LessThan0~1_combout\ = (((!\cntr|int_q\(5)) # (!\cntr|int_q\(3))) # (!\cntr|int_q\(7))) # (!\cntr|int_q\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(6),
	datab => \cntr|int_q\(7),
	datac => \cntr|int_q\(3),
	datad => \cntr|int_q\(5),
	combout => \cntr|LessThan0~1_combout\);

\cntr|int_q[7]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[7]~20_combout\ = (\rst~input_o\) # ((!\cntr|LessThan0~0_combout\ & !\cntr|LessThan0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|LessThan0~0_combout\,
	datab => \cntr|LessThan0~1_combout\,
	datad => \rst~input_o\,
	combout => \cntr|int_q[7]~20_combout\);

\cntr|int_q[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[0]~8_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(0));

\cntr|int_q[1]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[1]~10_combout\ = (\cntr|int_q\(1) & (!\cntr|int_q[0]~9\)) # (!\cntr|int_q\(1) & ((\cntr|int_q[0]~9\) # (GND)))
-- \cntr|int_q[1]~11\ = CARRY((!\cntr|int_q[0]~9\) # (!\cntr|int_q\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(1),
	datad => VCC,
	cin => \cntr|int_q[0]~9\,
	combout => \cntr|int_q[1]~10_combout\,
	cout => \cntr|int_q[1]~11\);

\cntr|int_q[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[1]~10_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(1));

\cntr|int_q[2]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cntr|int_q[2]~12_combout\ = (\cntr|int_q\(2) & (\cntr|int_q[1]~11\ $ (GND))) # (!\cntr|int_q\(2) & (!\cntr|int_q[1]~11\ & VCC))
-- \cntr|int_q[2]~13\ = CARRY((\cntr|int_q\(2) & !\cntr|int_q[1]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(2),
	datad => VCC,
	cin => \cntr|int_q[1]~11\,
	combout => \cntr|int_q[2]~12_combout\,
	cout => \cntr|int_q[2]~13\);

\cntr|int_q[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[2]~12_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(2));

\cntr|int_q[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \cntr|int_q[3]~14_combout\,
	asdata => \rst~_wirecell_combout\,
	sload => \cntr|int_q[7]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cntr|int_q\(3));

\decode|Mux4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux4~3_combout\ = (\cntr|int_q\(3) & (\cntr|int_q\(4) & \cntr|int_q\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(3),
	datab => \cntr|int_q\(4),
	datac => \cntr|int_q\(2),
	combout => \decode|Mux4~3_combout\);

\decode|Mux4~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux4~12_combout\ = (\decode|Mux4~3_combout\) # ((\cntr|int_q\(7)) # ((\cntr|int_q\(6)) # (\cntr|int_q\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decode|Mux4~3_combout\,
	datab => \cntr|int_q\(7),
	datac => \cntr|int_q\(6),
	datad => \cntr|int_q\(5),
	combout => \decode|Mux4~12_combout\);

\irom|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \irom|Mux0~0_combout\ = (!\cntr|int_q\(5) & ((\cntr|int_q\(2) & ((!\cntr|int_q\(4)) # (!\cntr|int_q\(3)))) # (!\cntr|int_q\(2) & ((\cntr|int_q\(3)) # (\cntr|int_q\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(2),
	datab => \cntr|int_q\(3),
	datac => \cntr|int_q\(4),
	datad => \cntr|int_q\(5),
	combout => \irom|Mux0~0_combout\);

\irom|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \irom|Mux1~0_combout\ = (\cntr|int_q\(1) & ((\cntr|int_q\(2) $ (!\cntr|int_q\(4))))) # (!\cntr|int_q\(1) & ((\cntr|int_q\(0) & (\cntr|int_q\(2) & \cntr|int_q\(4))) # (!\cntr|int_q\(0) & ((\cntr|int_q\(2)) # (\cntr|int_q\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(0),
	datab => \cntr|int_q\(1),
	datac => \cntr|int_q\(2),
	datad => \cntr|int_q\(4),
	combout => \irom|Mux1~0_combout\);

\irom|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \irom|Mux1~1_combout\ = (\cntr|int_q\(1) & ((\cntr|int_q\(2) $ (!\cntr|int_q\(4))) # (!\cntr|int_q\(0)))) # (!\cntr|int_q\(1) & ((\cntr|int_q\(2) & ((!\cntr|int_q\(4)))) # (!\cntr|int_q\(2) & ((\cntr|int_q\(0)) # (\cntr|int_q\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011101111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(0),
	datab => \cntr|int_q\(1),
	datac => \cntr|int_q\(2),
	datad => \cntr|int_q\(4),
	combout => \irom|Mux1~1_combout\);

\irom|Mux1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \irom|Mux1~2_combout\ = (\cntr|int_q\(5)) # ((\cntr|int_q\(3) & (\irom|Mux1~0_combout\)) # (!\cntr|int_q\(3) & ((\irom|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(5),
	datab => \irom|Mux1~0_combout\,
	datac => \irom|Mux1~1_combout\,
	datad => \cntr|int_q\(3),
	combout => \irom|Mux1~2_combout\);

\decode|Mux2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux2~2_combout\ = (!\cntr|int_q\(6) & (!\cntr|int_q\(7) & ((\irom|Mux0~0_combout\) # (!\irom|Mux1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(6),
	datab => \cntr|int_q\(7),
	datac => \irom|Mux0~0_combout\,
	datad => \irom|Mux1~2_combout\,
	combout => \decode|Mux2~2_combout\);

\decode|Mux17~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux17~0_combout\ = (!\cntr|int_q\(6) & !\cntr|int_q\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \cntr|int_q\(6),
	datad => \cntr|int_q\(7),
	combout => \decode|Mux17~0_combout\);

\irom|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \irom|Mux2~0_combout\ = (!\cntr|int_q\(2) & (!\cntr|int_q\(3) & ((\cntr|int_q\(0)) # (\cntr|int_q\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(0),
	datab => \cntr|int_q\(1),
	datac => \cntr|int_q\(2),
	datad => \cntr|int_q\(3),
	combout => \irom|Mux2~0_combout\);

\decode|Mux17~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux17~1_combout\ = (\decode|Mux17~0_combout\ & (\irom|Mux2~0_combout\ & (!\cntr|int_q\(4) & !\cntr|int_q\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decode|Mux17~0_combout\,
	datab => \irom|Mux2~0_combout\,
	datac => \cntr|int_q\(4),
	datad => \cntr|int_q\(5),
	combout => \decode|Mux17~1_combout\);

\decode|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux7~0_combout\ = (\decode|Mux17~1_combout\ & (((\irom|Mux1~2_combout\ & !\irom|Mux0~0_combout\)) # (!\decode|Mux17~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decode|Mux17~1_combout\,
	datab => \irom|Mux1~2_combout\,
	datac => \irom|Mux0~0_combout\,
	datad => \decode|Mux17~0_combout\,
	combout => \decode|Mux7~0_combout\);

\decode|Mux18~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux18~2_combout\ = (\cntr|int_q\(6)) # ((\cntr|int_q\(7)) # ((\decode|Mux17~1_combout\) # (!\irom|Mux0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(6),
	datab => \cntr|int_q\(7),
	datac => \decode|Mux17~1_combout\,
	datad => \irom|Mux0~0_combout\,
	combout => \decode|Mux18~2_combout\);

\decode|Mux17~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux17~2_combout\ = (\decode|Mux17~1_combout\ & (!\irom|Mux1~2_combout\ & ((!\irom|Mux0~0_combout\) # (!\decode|Mux17~0_combout\)))) # (!\decode|Mux17~1_combout\ & (\decode|Mux17~0_combout\ & (\irom|Mux0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decode|Mux17~0_combout\,
	datab => \irom|Mux0~0_combout\,
	datac => \irom|Mux1~2_combout\,
	datad => \decode|Mux17~1_combout\,
	combout => \decode|Mux17~2_combout\);

\decode|Mux0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux0~2_combout\ = (\cntr|int_q\(6)) # ((\cntr|int_q\(7)) # ((!\irom|Mux0~0_combout\) # (!\irom|Mux1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cntr|int_q\(6),
	datab => \cntr|int_q\(7),
	datac => \irom|Mux1~2_combout\,
	datad => \irom|Mux0~0_combout\,
	combout => \decode|Mux0~2_combout\);

\decode|Mux15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux15~0_combout\ = (\irom|Mux1~2_combout\ & (\decode|Mux17~0_combout\ & (\irom|Mux0~0_combout\))) # (!\irom|Mux1~2_combout\ & (\decode|Mux17~1_combout\ & ((!\irom|Mux0~0_combout\) # (!\decode|Mux17~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decode|Mux17~0_combout\,
	datab => \irom|Mux0~0_combout\,
	datac => \irom|Mux1~2_combout\,
	datad => \decode|Mux17~1_combout\,
	combout => \decode|Mux15~0_combout\);

\decode|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \decode|Mux14~0_combout\ = (\decode|Mux17~0_combout\ & (!\irom|Mux1~2_combout\ & (!\irom|Mux0~0_combout\ & !\decode|Mux17~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \decode|Mux17~0_combout\,
	datab => \irom|Mux1~2_combout\,
	datac => \irom|Mux0~0_combout\,
	datad => \decode|Mux17~1_combout\,
	combout => \decode|Mux14~0_combout\);

ww_hex2(0) <= \hex2[0]~output_o\;

ww_hex2(1) <= \hex2[1]~output_o\;

ww_hex2(2) <= \hex2[2]~output_o\;

ww_hex2(3) <= \hex2[3]~output_o\;

ww_hex2(4) <= \hex2[4]~output_o\;

ww_hex2(5) <= \hex2[5]~output_o\;

ww_hex2(6) <= \hex2[6]~output_o\;

ww_hex2(7) <= \hex2[7]~output_o\;

ww_hex1(0) <= \hex1[0]~output_o\;

ww_hex1(1) <= \hex1[1]~output_o\;

ww_hex1(2) <= \hex1[2]~output_o\;

ww_hex1(3) <= \hex1[3]~output_o\;

ww_hex1(4) <= \hex1[4]~output_o\;

ww_hex1(5) <= \hex1[5]~output_o\;

ww_hex1(6) <= \hex1[6]~output_o\;

ww_hex1(7) <= \hex1[7]~output_o\;

ww_hex0(0) <= \hex0[0]~output_o\;

ww_hex0(1) <= \hex0[1]~output_o\;

ww_hex0(2) <= \hex0[2]~output_o\;

ww_hex0(3) <= \hex0[3]~output_o\;

ww_hex0(4) <= \hex0[4]~output_o\;

ww_hex0(5) <= \hex0[5]~output_o\;

ww_hex0(6) <= \hex0[6]~output_o\;

ww_hex0(7) <= \hex0[7]~output_o\;

ww_LEDs(0) <= \LEDs[0]~output_o\;

ww_LEDs(1) <= \LEDs[1]~output_o\;

ww_LEDs(2) <= \LEDs[2]~output_o\;

ww_LEDs(3) <= \LEDs[3]~output_o\;

ww_LEDs(4) <= \LEDs[4]~output_o\;

ww_LEDs(5) <= \LEDs[5]~output_o\;

ww_LEDs(6) <= \LEDs[6]~output_o\;

ww_LEDs(7) <= \LEDs[7]~output_o\;

ww_motors(0) <= \motors[0]~output_o\;

ww_motors(1) <= \motors[1]~output_o\;

ww_motors(2) <= \motors[2]~output_o\;

ww_motors(3) <= \motors[3]~output_o\;

ww_beeper <= \beeper~output_o\;
END structure;


