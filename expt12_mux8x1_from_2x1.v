module mux_8x1_using_2x1(in, sel, out);
input [7:0] in;
input [2:0] sel;
output out;
wire a1;
wire a2;
wire a3;
wire a4;
wire b1;
wire b2;

mux_2x1 m1(in[0], in[1], sel[0], a1);
mux_2x1 m2(in[2], in[3], sel[0], a2);
mux_2x1 m3(in[4], in[5], sel[0], a3);
mux_2x1 m4(in[6], in[7], sel[0], a4);
mux_2x1 m5(a1, a2, sel[1], b1);
mux_2x1 m6(a3, a4, sel[1], b2);
mux_2x1 m7(b1, b2, sel[2], out);

endmodule
