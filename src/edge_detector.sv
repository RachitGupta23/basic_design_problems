//1 bit edge detector
//creates 3 output signals to indicate: rising edge, falling edge, toggle
//corner case: there will be one false rising edge if src is high out of reset. Gated using an internal valid signal
module edge_detector (
	input logic clk,
	input logic resetn,

	input logic src,

	output logic src_rise,
	output logic src_fall,
	output logic src_toggle
);

logic src_q1;
logic valid;

always@(posedge clk or negedge resetn) begin
	if(!resetn) begin
		src_q1 <= 1'b0;
	end else begin
		src_q1 <= src;
	end
end

always@(posedge clk or negedge resetn) begin
	if(!resetn) begin
		valid <= 1'b0;
	end else begin
		valid <= 1'b1;
	end
end

assign src_rise = valid ? (src & ~src_q1) : 1'b0;
assign src_fall = ~src & src_q1;
assign src_toggle = src_rise | src_fall;

endmodule
