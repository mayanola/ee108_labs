module verifier (input wire [63:0] password,
                input wire [63:0] username,
                output wire [0:0] valid);
    
	// FINISH HIM
	// declare
	wire [3:0] passlength;
	wire [31:0] hashedpass;
	wire [3:0] usernamelength;
	wire [2:0] username_addr;
	wire [0:0] username_valid;
	wire [31:0] storedpass;
	wire [0:0] match;
	
	length_finder pass_lf(
        .string(password),
        .length(passlength)
	);
	
	hasher h(
	   .data_len(passlength),
	   .data(password),
	   .hash(hashedpass)
	);
	
	// second col
	length_finder username_lf(
	   .string(username),
	   .length(usernamelength)
	);
	
	cam username_cam (
	   .data_len(usernamelength),
	   .data(username),
	   .addr(username_addr),
	   .valid(username_valid)
	);
	
	hash_rom pass_rom (
	   .addr(username_addr),
	   .data(storedpass)
	);
	
	assign match = hashedpass == storedpass;
	assign valid = match & username_valid;
	

endmodule