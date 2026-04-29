module half_adder(a, b, sum, carry);
input a;
input b;
output sum;
output carry;

assign sum = a ^ b;
assign carry = a & b;

endmodule

module full_adder(a, b, c, sum, carry);
input a;
input b;
input c;
output sum;
output carry;
wire p1;
wire p2;
wire p3;

assign sum = a ^ b ^ c;
assign p1 = a & b;
assign p2 = b & c;
assign p3 = a & c;
assign carry = p1 | p2 | p3;

endmodule

module half_subtractor(a, b, d, bo);
input a;
input b;
output d;
output bo;

assign d = a ^ b;
assign bo = (~a) & b;

endmodule

module full_subtractor(a, b, c, d, bo);
input a;
input b;
input c;
output d;
output bo;
wire x1;
wire x2;
wire x3;

assign d = a ^ b ^ c;
assign x1 = (~a) & b;
assign x2 = (~a) & c;
assign x3 = b & c;
assign bo = x1 | x2 | x3;

endmodule
