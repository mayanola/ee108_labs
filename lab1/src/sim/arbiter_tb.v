module arbiter_tb ();
    reg [7:0] in;
    reg [7:0] expected;
    wire [7:0] out;
    arbiter dut (.in(in), .out(out));

    initial begin
        // Basic test case #1
        in = 8'b00000110;
        expected = 8'b00000010;
        #5
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);

        // Basic test case #2
        in = 8'b00100000;
        expected = 8'b00100000;
        #5
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        /////// MY TESTS
         // Basic test cases
        in = 8'b00000001;
        expected = 8'b00000001;
        #5
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        in = 8'b00000110;
        expected = 8'b00000010;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        in = 8'b00100000;
        expected = 8'b00100000;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        // all 0s
        in = 8'b00000000;
        expected = 8'b00000000;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        

        // all 1s
        in = 8'b11111111;
        expected = 8'b00000001;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        // highest and lowest sb
        in = 8'b10000001;
        expected = 8'b00000001;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        // altermating 
        in = 8'b01010101;
        expected = 8'b00000001;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        in = 8'b10101010;
        expected = 8'b00000010;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        // MSB
        in = 8'b10000000;
        expected = 8'b10000000;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        // multiple bits, middle LSB
        in = 8'b00101100;
        expected = 8'b00000100;
        #5;
        if (out == expected)
            $display("PASS: %b -> %b, expected %b", in, out, expected);
        else
            $display("FAIL: %b -> %b, expected %b", in, out, expected);
        
        
        
        //// single bit tests
        in = 8'b00000001; expected = 8'b00000001; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b00000010; expected = 8'b00000010; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b00000100; expected = 8'b00000100; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b00001000; expected = 8'b00001000; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b00010000; expected = 8'b00010000; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b00100000; expected = 8'b00100000; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b01000000; expected = 8'b01000000; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
        in = 8'b10000000; expected = 8'b10000000; #5; if (out == expected) $display("PASS: %b -> %b, expected %b", in, out, expected); else $display("FAIL: %b -> %b, expected %b", in, out, expected);
    
        
        
        
        /////random tests
        repeat (20) begin
            in = $random;
            expected = 8'b00000000;
        
            // compute expected
            if (in[0]) expected = 8'b00000001;
            else if (in[1]) expected = 8'b00000010;
            else if (in[2]) expected = 8'b00000100;
            else if (in[3]) expected = 8'b00001000;
            else if (in[4]) expected = 8'b00010000;
            else if (in[5]) expected = 8'b00100000;
            else if (in[6]) expected = 8'b01000000;
            else if (in[7]) expected = 8'b10000000;
        
            #5;
            if (out == expected)
                $display("PASS: %b -> %b, expected %b", in, out, expected);
            else
                $display("FAIL: %b -> %b, expected %b", in, out, expected);
    end
    
    
    
    end

endmodule

