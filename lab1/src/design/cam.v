module cam (input wire [3:0] data_len,
            input wire [63:0] data,
            output wire [2:0] addr,
            output wire [0:0] valid);
	// wire declarations
	wire [67:0] data_word;
	wire [7:0] entry_matches;
	wire [67:0] u0,u1,u2,u3,u4,u5,u6,u7;

	// data concatenation
	assign data_word = {data_len, data};
		
	// 8 equality comparisons
	assign entry_matches[0] = (data_word == 68'h3_00000000004F454C); // (3, LEO)
	assign entry_matches[1] = (data_word == 68'h5_0000004E4F524141); // (5, AARON)
	assign entry_matches[2] = (data_word == 68'h5_000000594C4C4F48); // (5, HOLLY)
	assign entry_matches[3] = (data_word == 68'h5_0000004449564144); // (5, DAVID)
	assign entry_matches[4] = (data_word == 68'h6_0000455249414C43); // (6, CLAIRE)
	assign entry_matches[5] = (data_word == 68'h5_0000004B4E415246); // (5, FRANK)
	assign entry_matches[6] = (data_word == 68'h5_00000045434E414C); // (5, LANCE)
	assign entry_matches[7] = (data_word == 68'h4_000000004E415952); // (4, RYAN)

	// encoder instantiation
	encoder length_encoder (
	   .in (entry_matches),
	   .out (addr)
	);
	
	// valid logic
	   // valid output should only be 1 if username matches smthn in the database
   assign valid = |entry_matches;
	
endmodule
