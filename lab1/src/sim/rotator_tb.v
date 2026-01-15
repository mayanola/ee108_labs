module rotator_tb ();

	// testing two different widths of rotator
    reg [7:0] in_8;
    reg [7:0] expected_8;
    wire [7:0] out_8;
    reg [7:0] distance_8;
    reg direction_8;
    rotator #(.WIDTH(8)) dut_8 (
        .in(in_8),
        .out(out_8),
        .distance(distance_8),
        .direction(direction_8)
    );

    reg [31:0] in_32;
    reg [31:0] expected_32;
    wire [31:0] out_32;
    reg [7:0] distance_32;
    reg direction_32;
    rotator #(.WIDTH(32)) dut_32 (
        .in(in_32),
        .out(out_32),
        .distance(distance_32),
        .direction(direction_32)
    );

    initial begin

        direction_8 = 0;
        distance_8 = 8'd2;
        in_8 = 8'b00010000;  
        expected_8 = 8'b00000100; 
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);

        direction_8 = 1;
        expected_8 = 8'b01000000;  
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);

        direction_8 = 0;
        distance_8 = 8'd8;
        in_8 = 8'b10000000; 
        expected_8 = 8'b10000000;  
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);

        direction_8 = 1;
        expected_8 = 8'b10000000;  
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);

        direction_8 = 0;
        distance_8 = 8'd7;
        in_8 = 8'b10000000;  
        expected_8 = 8'b00000001; 
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);

        direction_8 = 0;
        distance_8 = 8'd1;
        in_8 = 8'b00000010;  
        expected_8 = 8'b00000001;  
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);
        direction_8 = 0;
        distance_8 = 8'd0;
        in_8 = 8'b11110000;  
        expected_8 = 8'b11110000;  
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);

        direction_8 = 1;
        expected_8 = 8'b11110000;  
        #5
        $display ("%b -> %b, expected %b", in_8, out_8, expected_8);


        direction_32 = 0;
        distance_32 = 8'd4;
        in_32 = 32'hF0F0F0F0;  
        expected_32 = 32'h0F0F0F0F;  
        #5
        $display ("%h -> %h, expected %h", in_32, out_32, expected_32);

        direction_32 = 1;
        expected_32 = 32'h0F0F0F0F;  
        #5
        $display ("%h -> %h, expected %h", in_32, out_32, expected_32);

        direction_32 = 0;
        distance_32 = 8'd32;
        in_32 = 32'hAABBCCDD;  
        expected_32 = 32'hAABBCCDD;  
        #5
        $display ("%h -> %h, expected %h", in_32, out_32, expected_32);

        direction_32 = 1;
        expected_32 = 32'hAABBCCDD;  
        #5
        $display ("%h -> %h, expected %h", in_32, out_32, expected_32);


        direction_32 = 0;
        distance_32 = 8'd0;
        in_32 = 32'h12345678; 
        expected_32 = 32'h12345678;          #5
        $display ("%h -> %h, expected %h", in_32, out_32, expected_32);

        direction_32 = 1;
        expected_32 = 32'h12345678;          #5
        $display ("%h -> %h, expected %h", in_32, out_32, expected_32);

    end

endmodule
