`timescale 1ns/1ps

module carry_skip_adder_tb;

    reg  [7:0] A;
    reg  [7:0] B;
    reg        Cin;

    wire [7:0] Sum;
    wire       Cout;

    carry_skip_adder uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        $display("======================================================");
        $display("             8-BIT CARRY SKIP ADDER");
        $display("======================================================");
        $display(" Time   A          B          Cin   Sum        Cout");
        $display("------------------------------------------------------");

        // Test 1
        A = 8'b00001111;
        B = 8'b00000001;
        Cin = 0;
        #10;
        $display("%4t   %b   %b    %b     %b     %b",
                 $time, A, B, Cin, Sum, Cout);

        // Test 2
        A = 8'b10101010;
        B = 8'b01010101;
        Cin = 0;
        #10;
        $display("%4t   %b   %b    %b     %b     %b",
                 $time, A, B, Cin, Sum, Cout);

        // Test 3
        A = 8'b11111111;
        B = 8'b00000001;
        Cin = 0;
        #10;
        $display("%4t   %b   %b    %b     %b     %b",
                 $time, A, B, Cin, Sum, Cout);

        // Test 4
        A = 8'b11110000;
        B = 8'b00001111;
        Cin = 1;
        #10;
        $display("%4t   %b   %b    %b     %b     %b",
                 $time, A, B, Cin, Sum, Cout);

        // Test 5
        A = 8'b11111111;
        B = 8'b11111111;
        Cin = 1;
        #10;
        $display("%4t   %b   %b    %b     %b     %b",
                 $time, A, B, Cin, Sum, Cout);

        // Test 6
        A = 8'b00110011;
        B = 8'b00001101;
        Cin = 1;
        #10;
        $display("%4t   %b   %b    %b     %b     %b",
                 $time, A, B, Cin, Sum, Cout);

        $display("======================================================");

        $finish;
    end

endmodule
