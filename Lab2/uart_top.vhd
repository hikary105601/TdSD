-------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/19/2015 10:24:29 AM
-- Design Name: 
-- Module Name: uart_top
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
--////////////////////////////////////////////////////////////////////////////////

library IEEE;
use IEEE.std_logic_1164.all;

entity uart_top is
	port(
		--Write side inputs
		clk_pin: in std_logic;		-- Clock input (from pin)
		--rst_pin: in std_logic;		-- Active HIGH reset (from pin)
		--btn_pin: in std_logic;		-- Button to swap high and low bits
		rxd_pin: in std_logic; 		-- Uart input
		txd_pin:    out    std_logic    -- Uart output
		--led_pins: out std_logic_vector(3 downto 0) -- 4 LED outputs
	);
end;

architecture uart_top_arq of uart_top is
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
			CLOCK_RATE: integer := 50E6
		);
		port(
			-- Write side inputs
			clk_pin:	in std_logic;      					-- Clock input (from pin)
			rst_pin: 	in std_logic;      					-- Active HIGH reset (from pin)
			btn_pin: 	in std_logic;      					-- Button to swap high and low bits
			rxd_pin: 	in std_logic;      					-- RS232 RXD pin - directly from pin
			led_pins: 	out std_logic_vector(3 downto 0)    -- 8 LED outputs
		);
	end component;

    signal loopback: std_logic;
    signal rst_pin_vio: std_logic_vector(0 downto 0);		-- Active HIGH reset (from pin)
	signal btn_pin_vio: std_logic_vector(0 downto 0);		-- Button to swap high and low bits
	signal led_pins_vio: std_logic_vector(3 downto 0);      -- 4 LED outputs
	
begin
    loopback <=  not rxd_pin; 
    txd_pin <=  not loopback;
	
	U0: uart_led
		generic map(
			BAUD_RATE => 115200,
			CLOCK_RATE => 125E6
		)
		port map(
			clk_pin => clk_pin,  	-- Clock input (from pin)
			rst_pin => rst_pin_vio(0),  	-- Active HIGH reset (from pin)
			btn_pin => btn_pin_vio(0),  	-- Button to swap high and low bits
			rxd_pin => rxd_pin,  	-- RS232 RXD pin - directly from pin
			led_pins => led_pins_vio 	-- 8 LED outputs
		);
		
    vio : vio_0
      PORT MAP (
        clk => clk_pin,
        probe_in0 => led_pins_vio,
        probe_out0 => btn_pin_vio,
        probe_out1 => rst_pin_vio
      );

end;
