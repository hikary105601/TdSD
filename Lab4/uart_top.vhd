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
		txd_pin: out std_logic     -- Uart output
		--led_pins: out std_logic_vector(3 downto 0) -- 4 LED outputs
	);
end;
	

architecture uart_top_arq of uart_top is
    COMPONENT ila_0
        PORT (
            clk : IN STD_LOGIC;
            probe0 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
            probe1 : IN STD_LOGIC_VECTOR(0 DOWNTO 0)
        );
    END COMPONENT;
    
    COMPONENT vio_0
      PORT (
        clk : IN STD_LOGIC;
        probe_in0 : IN STD_LOGIC_VECTOR(3 DOWNTO 0); -- leds
        probe_out0 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0); -- btn
        probe_out1 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0) -- rst
      );
    END COMPONENT;
    
    component clk_wiz_0 is
        Port(
            clk_out1: out   STD_LOGIC;
            reset:    in    STD_LOGIC;
            locked:   out   STD_LOGIC;
            clk_in1:  in    STD_LOGIC
        );
    end component;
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
    signal clk50: std_logic;
    signal btn_vio: std_logic_vector(0 downto 0);
    signal rst_vio: std_logic_vector(0 downto 0);
    signal leds_vio: std_logic_vector(3 downto 0);
    
begin
    loopback <= not rxd_pin;
    txd_pin <= not loopback;
    
    instance_ila : ila_0
        PORT MAP (
            clk => clk_pin,
            probe0(0) => clk_pin,
            probe1(0) => clk50
        );
    instance_vio: vio_0
      PORT MAP (
        clk => clk_pin,
        probe_in0 => leds_vio,
        probe_out0 => btn_vio,
        probe_out1 => rst_vio
      );
      
    clk0: clk_wiz_0
        port map(
            clk_out1 => clk50,
            reset => rst_vio(0),
            locked => open,
            clk_in1 => clk_pin
            );
            
	U0: uart_led
		generic map(
			BAUD_RATE => 115200,
			CLOCK_RATE => 50E6
		)
		port map(
			clk_pin => clk50,  	-- Clock input (from pin)
			rst_pin => rst_vio(0),  	-- Active HIGH reset (from pin)
			btn_pin => btn_vio(0),  	-- Button to swap high and low bits
			rxd_pin => rxd_pin,  	-- RS232 RXD pin - directly from pin
			led_pins => leds_vio 	-- 8 LED outputs
		);
end;
