module rotator #(parameter integer WIDTH=1) (
               input wire [WIDTH-1:0] in,
               output wire [WIDTH-1:0] out,
               input wire [7:0] distance,
               input wire [0:0] direction
);

	// Declarations
	wire [(WIDTH*2)-1:0] double_in;
	wire [(WIDTH*2)-1:0] double_rot_l;
	wire [(WIDTH*2)-1:0] double_rot_r;
	wire [WIDTH-1:0] rot_l;
	wire [WIDTH-1:0] rot_r;
	
	// Rotating logic
	assign double_in = {in, in};
	assign double_rot_l = double_in << distance;
	assign double_rot_r = double_in >> distance;
	   
	   // split up these (concatenated double_in)
	   // take WIDTH bits out
	assign rot_l = double_rot_l[(WIDTH*2)-1:WIDTH];
	assign rot_r = double_rot_r[WIDTH-1:0];        // sliding window trick to produce wrap around behavior
	
	// Output mux logic
	assign out = direction ? rot_l : rot_r;    // is direction is 1 rotate left, if 0 right
	
endmodule
