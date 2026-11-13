-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
-- Date        : Fri Nov  6 11:58:53 2026
-- Host        : LAPTOP-85G4EUI1 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -mode pin_planning -force -port_diff_buffers {C:/Users/Hikar/OneDrive/Documents/UBA/taller
--               sistemas digitales/Lab5/Practica05/uart_top.vhd}
-- Design      : ios
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

---- The following library declaration should be present if 
---- instantiating any Xilinx primitives in this code.
library UNISIM;
use UNISIM.VComponents.all;


entity ios is
  Port ( 
    --led_pins : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk_pin : in STD_LOGIC;
    --btn_pin : in STD_LOGIC;
    --rst_pin : in STD_LOGIC;
    rxd_pin : in STD_LOGIC;
    txd_pin : out STD_LOGIC
  );

end ios;

architecture STRUCTURE of ios is
COMPONENT vio_0
  PORT (
    clk : IN STD_LOGIC;
    probe_in0 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    probe_out0 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    probe_out1 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0)
  );
END COMPONENT;

component uart_led is
generic(
  BAUD_RATE: integer := 115200;    
  CLOCK_RATE: integer := 125E6 
  ); 
 port( 
  clk_pin: in std_logic;  -- Clock input (from pin) 
  rst_pin:  in std_logic;  -- Active HIGH reset (from pin) 
  btn_pin: in std_logic;  -- Button to swap high and low bits 
  rxd_pin: in std_logic;  -- RS232 RXD pin - directly from pin 
  led_pins:out std_logic_vector(3 downto 0)    -- 8 LED outputs 
  ); 
 end component; 
 
signal loopback: std_logic;
signal led_vio: std_logic_vector(3 downto 0);
signal btn_vio: std_logic_vector(0 downto 0);
signal rst_vio: std_logic_vector(0 downto 0);

begin
loopback <= not rxd_pin; 
txd_pin <= not loopback; 

your_instance_name : vio_0
  PORT MAP (
    clk => clk_pin,
    probe_in0 => led_vio,
    probe_out0 => btn_vio,
    probe_out1 => rst_vio
  );

U0: uart_led 
 generic map( 
  BAUD_RATE => 115200, 
  CLOCK_RATE => 125E6 
  ) 
 port map( 
  clk_pin => clk_pin,   -- Clock input (from pin) 
  rst_pin => rst_vio(0),   -- Active HIGH reset (from pin) 
  btn_pin => btn_vio(0),   -- Button to swap high and low bits 
  rxd_pin => rxd_pin,   -- RS232 RXD pin - directly from pin 
  led_pins => led_vio  -- 8 LED outputs 
  );
end STRUCTURE;
