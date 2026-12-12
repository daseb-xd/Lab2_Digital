module sumadorrestador(
input [3:0] A, B,
input sel,
output [3:0] S,
output BCout
);

Sumador_4b sumres (A, (B^{4{sel}}), sel, S, BCout);

endmodule
