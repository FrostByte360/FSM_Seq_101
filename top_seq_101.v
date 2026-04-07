// Top-level design for sequence 101

module top_seq_101 (out, state, clk_led, in, clk_in, rst_n);

	// Ports
	input 			in;
	input 			clk_in;
	input 			rst_n;
	output 			clk_led;
	output 			out;
	output [1:0] 	state;
	
	// Nets
	wire clk_wire;
	
	// Clock Divider Instance
	clk_div #(.PERIOD_OUT(3)) clk_div_inst (
		.clk_out (clk_wire),
		.clk_led (clk_led),
		.clk_in (clk_in)
		);
		
	// Sequence 101 Instance
	seq_101 seq_101_inst (
		.out (out),
		.state (state),
		.in (in),
		.clk (clk_wire),
		.rst_n (rst_n)
		);	
	
endmodule 