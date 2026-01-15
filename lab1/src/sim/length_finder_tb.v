module length_finder_tb ();

   reg [63:0] in;
   wire [3:0] len;
   reg [3:0] expected;  // Declare the expected output value as a reg

   // Instantiate the DUT (Device Under Test)
   length_finder dut (
      .string (in),
      .length (len)
   );

   // Helper task to print `in` as a string (using binary input)
   task print_string(input [63:0] str);
      integer i;
      begin
         $write("Input (String): \"");
         for (i = 0; i < 8; i = i + 1) begin
            $write("%c", str[8*i +: 8]);  // Print each byte as a character
         end
         $write("\"\n");
      end
   endtask

   initial begin
      in = 64'b0100000101000010010000110100010001000101010001100100011101000100; expected = 8; #5;
      print_string(in);  // Display the input as a string
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);

      in = 64'b0100000101000011010000100100010101000110010001000100010101000100; expected = 8; #5;
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);

      in = 64'b0100001101000011010000100100000101000110010001100100000101000101; expected = 8; #5;
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);

      in = 64'b0100100101000010010100100100001101000101010001010100010001000101; expected = 8; #5;
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);

      in = 64'b0100010001000001010000010100011101000100010001010100011001000001; expected = 8; #5;
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);
         
         
      //////// edge cases
      
      // all 0s
      
      in = 64'b0000000000000000000000000000000000000000000000000000000000000000; expected = 0; #5;
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);
         
         
      // all 1s
      in = 64'b1111111111111111111111111111111111111111111111111111111111111111; expected = 8; #5;
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);
         
      
      // only one character
      //in = 64'b0100000100000000000000000000000000000000000000000000000000000000; expected = 1; #5;
      // wow ok basically sometimes testbench processes several bits / packs them into x (unknown)
      in = {56'h0, 8'h41};
      print_string(in);
      if (len == expected) 
         $display("PASS: %b -> %d, expected %d", in, len, expected); 
      else 
         $display("FAIL: %b -> %d, expected %d", in, len, expected);
         

   end
endmodule

