module segin (
input [3:0] A,
output Ao, B, C, D, E, F, G
);

assign Ao = A[3] | A[1] + (~A[3] & ~A[1] & (A[2] ~^ A[0]));
assign B = A[3] | (~A[3]&~A[2]) | (A[0] ~^ A[1]);
assign C = A[3] | A[2] | ~A[1] | A[0];
assign D = A[3] | (A[1] & ~A[0]) | (A[1] & ~A[2]) | (~A[3] & ~A[1] & (A[2] ~^ A[0]));
assign E = (~A[3] & ~A[2] & ~A[0]) | (~A[3] & A[1] & ~A[0]) | (A[3] & ~A[2] & ~A[1] & ~A[0]);
assign F = A[3] | (~A[1] & ~A[0]) | (A[2] & ~A[0]) | (A[2] & ~A[1]);
assign G = A[3] | (A[2] ^ A[1]) | (A[1] & ~A[0]);

endmodule
