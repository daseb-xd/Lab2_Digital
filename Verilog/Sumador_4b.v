module Sumador_4b(
input [3:0] A4, B4, 
input Cin4,
output [3:0] S4,
output Cout4
);

wire cout1, cout2, cout3;

Sumador sum0 (A4[0], B4[0], Cin4, S4[0], cout1);
Sumador sum1 (A4[1], B4[1], cout1, S4[1], cout2);
Sumador sum2 (A4[2], B4[2], cout2, S4[2], cout3);
Sumador sum3 (A4[3], B4[3], cout3, S4[3], Cout4);

endmodule
