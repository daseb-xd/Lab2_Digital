module Sumador( 
input A, B, Cin,
output S, Cout
);

assign S = A ^ B ^ Cin;
assign Cout =  Cin & A | Cin & B | A & B;

endmodule
