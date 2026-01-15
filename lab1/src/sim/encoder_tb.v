module encoder_tb ();
    reg [7:0] in;
    reg [2:0] expected;
    wire [2:0] out;
    integer i;
    encoder dut (.in(in), .out(out));

    initial begin
       // A few basic test cases
       in = 8'b00000001;
       expected = 3'd0;
       #5
       $display("%b -> %d, expected %d", in, out, expected);

       in = 8'b10000000;
       expected = 3'd7;
       #5
       $display("%b -> %d, expected %d", in, out, expected);


       // repeat loop with base case
     //  reg [7:0] in;
     //  integer i;
       
       

       in = 8'b00000001;
       expected = 3'd0;
       #5
       $display("%b -> %d, expected %d", in, out, expected);

       in = 8'b00000010;
       expected = 3'd1;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       
       in = 8'b00000100;
       expected = 3'd3;
       #5
       $display("%b -> %d, expected %d", in, out, expected);

       in = 8'b00001000;
       expected = 3'd4;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       
       in = 8'b00010000;
       expected = 3'd5;
       #5
       $display("%b -> %d, expected %d", in, out, expected);

       in = 8'b00100000;
       expected = 3'd6;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       
       
       in = 8'b10000000;
       expected = 3'd7;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       



       // edge cases
       in = 8'b00000000;
       expected = 3'd0;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       
       in = 8'b00000011;
       expected = 3'd0;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       
       in = 8'b10101010;
       expected = 3'd0;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       
       in = 8'b11111111;
       expected = 3'd0;
       #5
       $display("%b -> %d, expected %d", in, out, expected);
       

    end

endmodule
