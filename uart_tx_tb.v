`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   10:31:02 05/07/2026
// Design Name:   uart_tx
// Module Name:   /home/ise/Documents/verilog/uart/uart_tx_tb.v
// Project Name:  uart
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: uart_tx
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module uart_tx_tb;

	// Inputs
	reg clk;
	reg rst;
	reg tx_start;
	reg [7:0] data_in;

	// Outputs
	wire tx;
	wire tx_busy;

	// Instantiate the Unit Under Test (UUT)
	uart_tx uut (
		.clk(clk), 
		.rst(rst), 
		.tx_start(tx_start), 
		.data_in(data_in), 
		.tx(tx), 
		.tx_busy(tx_busy)
	);
//clock generation
always #5 clk=~clk;
	initial begin
		// Initialize Inputs
		clk = 0;
		rst = 1;
		tx_start = 0;
		
		#10;
		rst=0;
		data_in=8'b10101010;
		
		tx_start=1;
		#10;
		
		tx_start=1;
		#10;
		
		tx_start=0;
		#130;
		
		$finish;

	end
      
endmodule

