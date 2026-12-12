module segout (
input [3:0] A,
input Sel,
output Ao, B, C, D, E, F, G, G1, BC1
);

assign Ao = (((~A[3] & ~A[1]) | (~Sel & A[3] & A[1])) & (A[2] ^ A[0])) | (Sel & A[3] & A[2] & (A[0] ~^ A[1]));
assign B = (~A[3] & A[2] & (A[1] ^ A[0])) | (Sel & A[3] & ~A[2] & A[1]) | (~Sel & A[3] & A[2] & A[1] & A[0]);
assign C = (~A[3] & ~A[2] & A[1] & ~A[0]) | (~Sel & A[3] & A[2] & ~A[1] & ~A[0]) | (Sel & A[3] & A[2] & A[1] & ~A[0]);
assign D = (((~A[3] & ~A[1]) | (~Sel & A[3] & A[1])) & (A[2] ^ A[0])) | (Sel & A[3] & ~A[1] & (A[2] ^ A[0])) | (((~A[3] & A[0]) | (Sel & A[3] & A[0])) & A[2] & A[1]);
assign E = A[0] | (~A[3] & A[2] & ~A[1]) | (A[3] & A[2] & (Sel ^ A[1]));
assign F= (~A[3] & ~A[2] & A[0]) | (~A[3] & A[1] & (A[2] ~^ A[0])) | (~Sel & A[3] & A[2] & ~A[1]) | (A[3] & ~A[2] & A[0] & (Sel ^ A[1])) | (Sel & A[3] & A[2] & (A[1] | A[0]));
assign G = (~A[3] & ~A[2] & ~A[1]) | (~A[3] & A[2] & A[1] & A[0]) | (~Sel & A[3] & ~A[2] & A[1]) | (Sel & A[3] & A[0] & (A[2] ~^ A[1]));
assign G1 = Sel & A[3];
assign BC1 = ~Sel & A[3] & (A[1] | A[2]);

endmodule
