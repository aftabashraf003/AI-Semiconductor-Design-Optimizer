module full_adder(input wire A, B, Cin, output wire Sum, Cout);
wire S1, C1, C2;
assign S1 = A ^ B;
assign C1 = A & B;
assign Sum = S1 ^ Cin;
assign C2 = S1 & Cin;
assign Cout = C1 | C2;
endmodule
