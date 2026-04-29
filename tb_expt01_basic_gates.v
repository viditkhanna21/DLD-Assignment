module tb_exp1();
reg a;
reg b;
wire and_out;
wire or_out;
wire nand_out;
wire nor_out;
wire notb_out;
wire xor_out;
wire xnor_out;

gate_logic uut(a, b, and_out, or_out, nand_out, nor_out, notb_out, xor_out, xnor_out);

initial
begin
    $dumpfile("exp1.vcd");
    $dumpvars(0, tb_exp1);
    $display("a b and or nand nor notb xor xnor");
    $monitor("%b %b %b %b %b %b %b %b %b", a, b, and_out, or_out, nand_out, nor_out, notb_out, xor_out, xnor_out);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    a = 0; b = 0; #10;
    $finish;
end

endmodule
