-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- PROGRAM		"Quartus II 64-Bit"
-- VERSION		"Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"
-- CREATED		"Thu May 01 22:20:07 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY group4_2023510142_Nursena_ALU IS 
	PORT
	(
		RS :  IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		S2 :  IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		SEL :  IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
		Overflow :  OUT  STD_LOGIC;
		RD :  OUT  STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END group4_2023510142_Nursena_ALU;

ARCHITECTURE bdf_type OF group4_2023510142_Nursena_ALU IS 

COMPONENT shift_mux0
	PORT(data1 : IN STD_LOGIC;
		 data0 : IN STD_LOGIC;
		 sel : IN STD_LOGIC;
		 result : OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT arithmetic_mux
	PORT(sel : IN STD_LOGIC;
		 data0x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data1x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 result : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END COMPONENT;

COMPONENT full_adder
	PORT(cin : IN STD_LOGIC;
		 dataa : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 datab : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 cout : OUT STD_LOGIC;
		 result : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END COMPONENT;

COMPONENT output_mux
	PORT(data0x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data1x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data2x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data3x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data4x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data5x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 data6x : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 sel : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		 result : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END COMPONENT;

SIGNAL	add_overflow :  STD_LOGIC;
SIGNAL	add_sel :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	and_op :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	arithmetic_op :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	not_op :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	shifted :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	xor_op :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_0 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_1 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_2 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_4 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_5 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_6 :  STD_LOGIC_VECTOR(0 TO 3);


BEGIN 
SYNTHESIZED_WIRE_0 <= '0';
SYNTHESIZED_WIRE_1 <= '0';
SYNTHESIZED_WIRE_6 <= "0000";



b2v_inst : shift_mux0
PORT MAP(data1 => RS(2),
		 data0 => SYNTHESIZED_WIRE_0,
		 sel => SEL(0),
		 result => shifted(3));


and_op <= RS AND S2;


b2v_inst10 : shift_mux0
PORT MAP(data1 => RS(0),
		 data0 => RS(2),
		 sel => SEL(0),
		 result => shifted(1));


b2v_inst11 : shift_mux0
PORT MAP(data1 => SYNTHESIZED_WIRE_1,
		 data0 => RS(1),
		 sel => SEL(0),
		 result => shifted(0));




SYNTHESIZED_WIRE_4 <= RS(3) AND SEL(0) AND SEL(2);


SYNTHESIZED_WIRE_5 <= add_overflow AND SYNTHESIZED_WIRE_2 AND SYNTHESIZED_WIRE_3;


not_op <= NOT(RS);



SYNTHESIZED_WIRE_2 <= NOT(SEL(2));



SYNTHESIZED_WIRE_3 <= NOT(SEL(1));



Overflow <= SYNTHESIZED_WIRE_4 OR SYNTHESIZED_WIRE_5;


b2v_inst25 : arithmetic_mux
PORT MAP(sel => SEL(0),
		 data0x => S2,
		 data1x => SYNTHESIZED_WIRE_6,
		 result => add_sel);



xor_op <= RS XOR S2;


b2v_inst4 : full_adder
PORT MAP(cin => SEL(0),
		 dataa => RS,
		 datab => add_sel,
		 cout => add_overflow,
		 result => arithmetic_op);


b2v_inst7 : output_mux
PORT MAP(data0x => arithmetic_op,
		 data1x => arithmetic_op,
		 data2x => and_op,
		 data3x => not_op,
		 data4x => xor_op,
		 data5x => shifted,
		 data6x => shifted,
		 sel => SEL,
		 result => RD);


b2v_inst9 : shift_mux0
PORT MAP(data1 => RS(1),
		 data0 => RS(3),
		 sel => SEL(0),
		 result => shifted(2));


END bdf_type;