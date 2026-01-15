module hash_round #(parameter integer ROUND=0)(
                input wire [31:0] in_state,
                input wire [7:0] in_byte,
                output wire [31:0] out_state);

	// DO IT GORDON lol
	//Declarations
	reg [7:0] mix;
	wire [7:0] mixed_a;
	wire [7:0] rotated_mixed_a;
	wire [7:0] a,b,c,d;
	wire[7:0] add1;
	
	//State splitting
	assign {d,c,b,a} = in_state;
	
	//Mix function
	always @(*) begin
	   case (ROUND)
	       3'd0, 3'd1, 3'd2: mix = (c&b) | ((~b)&d);
	       3'd3, 3'd4: mix = (c&b) | (b&d) | (c&d);
	       3'd5, 3'd6, 3'd7: mix = (c ^ b ^ d);
	       default: mix = 8'h00;
	   endcase
	end
	
	//Rotator
	assign add1 = mix + a;
	assign mixed_a = (mix+a) + in_byte;
	
	rotator #(.WIDTH(8)) rot (
	   .in(mixed_a),
	   .direction(1'b1),
	   .distance(ROUND),
	   .out(rotated_mixed_a)
	);
	
	assign out_state = {c,b,rotated_mixed_a, d};
	
endmodule
