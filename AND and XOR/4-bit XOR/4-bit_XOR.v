module xor_4bit(
    input a, b, c, d,
    output wire exclusive_or);

    wire intermediate1, intermediate2;

    assign intermediate1 = a ^ b;
    assign intermediate2 = c ^ d;
    assign exclusive_or = intermediate1 ^ intermediate2;

endmodule