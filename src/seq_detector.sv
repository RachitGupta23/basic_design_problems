//4 bit sequence detector
// takes in a 1 bit stream and pushes it into a 4 bit shift register
// currently hardcoded to detect a stream of '1011' that goes high on the last bit of the valid sequence
module seq_detector (
	input logic clk,
	input logic resetn,

	input src,

	output detect
);

logic [3:0] shift_reg;

genvar i;
always@(posedge clk or negedge resetn) begin
	if(!resetn) begin
		shift_reg <= 4'd0;
	end
	else begin
		shift_reg[0] <= src;
		for(i = 0; i < 3; i = i+1) begin
			shift_reg[i+1] <= shift_reg[i];
		end
	end
end

assign detect = (shift_reg == 4'b1011);
endmodule
