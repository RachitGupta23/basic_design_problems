// 4 client round robin arbiter
// 4 1-bit request that are registered when not already seen earlier and not serviced
// registered requests are cleared once finished, any new requests in between are dropped
// for multiple reqs active at once, the arbiter ensures that the requests are checked every loop
// minimum delay of 1 cycle, maximum delay of 4 cycles to service a request, all requests have equal priority
module rr_arbiter (
	input logic clk,
	input logic resetn,

	input logic [3:0] reqs,

	output logic [1:0] req_id,
	output logic finish
);

logic [3:0] reqs_sticky;
wire reqs_pending;

genvar i;
always@(posedge clk or negedge resetn) begin
	for(i = 0; i <= 3; i = i + 1) begin
		if(!resetn) begin
			reqs_sticky[i] <= 1'b0;
		end else begin
			if(reqs[i] && !reqs_sticky[i]) begin
				reqs_sticky[i] <= 1'b1;
			end
			else if (finish && (req_id == 2'(i)) begin
				reqs_sticky[i] <= 1'b0;
			end
		end
	end
end

assign reqs_pending = |reqs_sticky;

logic [1:0] counter;

always@(posedge clk or negedge resetn) begin
	if(!resetn) begin
		counter <= 2'd0;
	end
	else begin
		if(reqs_pending) begin
			counter <= nxt_counter;
		end
	end
end

assign req_id = counter;
assign finish = reqs_sticky[counter];
endmodule
