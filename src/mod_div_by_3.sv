//Divide by 3 clock divider.
//Creates two outputs that are freq/3.
//clk_by_3[0]: rising edge is aligned to the 2nd rising edge of the src clock.
//clk_by_3[1]: rising edge is aligned to the 3rd rising edge of the src clock.
//clk_req: gates clock generation when 0, clock is generated 1 cycle later
module mod_div_by_3 (
	input logic clk,
	input logic resetn,

	input logic clk_req,
	output logic[1:0] clk_by_3
);

logic [1:0] mod3_cnt;
wire [1:0] mod3_cnt_next;

assign mod3_cnt_next = ((mod3_cnt == 2'd2) | !clk_req) ? 2'd0 : mod3_cnt + 1'd1;

always@(posedge clk or negedge resetn) begin
	if(!resetn) begin
		mod3_cnt <= 2'd0;
	end else begin
		mod3_cnt <= mod3_cnt_next;
	end
end

always@(negedge clk) begin
	mod3_cnt_neg <= mod3_cnt;
end

always_comb begin
	clk_by_3 = mod3_cnt | mod3_cnt_neg;
end

endmodule
