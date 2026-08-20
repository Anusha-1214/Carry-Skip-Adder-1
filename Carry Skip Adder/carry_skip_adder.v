`timescale 1ns/1ps

module carry_skip_adder (
    input  [7:0] A,
    input  [7:0] B,
    input        Cin,
    output [7:0] Sum,
    output       Cout
);

    // Propagate signals
    wire [7:0] P;

    // Carry signals
    wire [8:0] C;

    // Block propagate signals
    wire P_block0;
    wire P_block1;

    assign P = A ^ B;

    assign C[0] = Cin;

    // ------------------------------------------------
    // Lower 4-bit block
    // ------------------------------------------------

    assign Sum[0] = P[0] ^ C[0];
    assign C[1] = (A[0] & B[0]) | (P[0] & C[0]);

    assign Sum[1] = P[1] ^ C[1];
    assign C[2] = (A[1] & B[1]) | (P[1] & C[1]);

    assign Sum[2] = P[2] ^ C[2];
    assign C[3] = (A[2] & B[2]) | (P[2] & C[2]);

    assign Sum[3] = P[3] ^ C[3];
    assign C[4] = (A[3] & B[3]) | (P[3] & C[3]);

    // Block propagate for lower block
    assign P_block0 = P[0] & P[1] & P[2] & P[3];

    // Carry skip for lower block
    wire carry_block0;

    assign carry_block0 =
           P_block0 ? C[0] : C[4];

    // ------------------------------------------------
    // Upper 4-bit block
    // ------------------------------------------------

    assign Sum[4] = P[4] ^ carry_block0;
    assign C[5] = (A[4] & B[4]) | (P[4] & carry_block0);

    assign Sum[5] = P[5] ^ C[5];
    assign C[6] = (A[5] & B[5]) | (P[5] & C[5]);

    assign Sum[6] = P[6] ^ C[6];
    assign C[7] = (A[6] & B[6]) | (P[6] & C[6]);

    assign Sum[7] = P[7] ^ C[7];
    assign C[8] = (A[7] & B[7]) | (P[7] & C[7]);

    // Block propagate for upper block
    assign P_block1 = P[4] & P[5] & P[6] & P[7];

    // Final carry skip
    assign Cout =
           P_block1 ? carry_block0 : C[8];

endmodule
