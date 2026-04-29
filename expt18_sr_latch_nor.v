module srlatch_nor(s, r, q, qo);
input s;
input r;
output q;
output qo;

assign q = ~(r | qo);
assign qo = ~(s | q);

endmodule
