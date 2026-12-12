module Sum7seg (
input [3:0] A, B,
input sel,
output AA, AB, AC, AD, AE, AF, AG,
output BA, BB, BC, BD, BE, BF, BG,
output AR, BR, CR, DR, ER, FR, GR, GR1, BCR1
);
segin segA (A, AA, AB, AC, AD, AE, AF, AG);
segin segB (B, BA, BB, BC, BD, BE, BF, BG);

wire [3:0] R;

sumadorrestador SumRes(A, B, sel, R, (Ov));
segout SegR (R, sel, AR, BR, CR, DR, ER, FR, GR, GR1, BCR1);

endmodule
