module tb_half_adder();
reg a;
reg b;
wire sum;
wire carry;

half_adder uut(a, b, sum, carry);

initial
begin
    $dumpfile("exp3_ha.vcd");
    $dumpvars(0, tb_half_adder);
    $display("half adder");
    $monitor("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish;
end

endmodule

module tb_full_adder();
reg a;
reg b;
reg c;
wire sum;
wire carry;

full_adder uut(a, b, c, sum, carry);

initial
begin
    $dumpfile("exp3_fa.vcd");
    $dumpvars(0, tb_full_adder);
    $display("full adder");
    $monitor("a=%b b=%b c=%b sum=%b carry=%b", a, b, c, sum, carry);
    a = 0; b = 0; c = 0; #10;
    a = 0; b = 0; c = 1; #10;
    a = 0; b = 1; c = 0; #10;
    a = 0; b = 1; c = 1; #10;
    a = 1; b = 0; c = 0; #10;
    a = 1; b = 0; c = 1; #10;
    a = 1; b = 1; c = 0; #10;
    a = 1; b = 1; c = 1; #10;
    $finish;
end

endmodule

module tb_half_subtractor();
reg a;
reg b;
wire d;
wire bo;

half_subtractor uut(a, b, d, bo);

initial
begin
    $dumpfile("exp3_hs.vcd");
    $dumpvars(0, tb_half_subtractor);
    $display("half subtractor");
    $monitor("a=%b b=%b d=%b bo=%b", a, b, d, bo);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish;
end

endmodule

module tb_full_subtractor();
reg a;
reg b;
reg c;
wire d;
wire bo;

full_subtractor uut(a, b, c, d, bo);

initial
begin
    $dumpfile("exp3_fs.vcd");
    $dumpvars(0, tb_full_subtractor);
    $display("full subtractor");
    $monitor("a=%b b=%b c=%b d=%b bo=%b", a, b, c, d, bo);
    a = 0; b = 0; c = 0; #10;
    a = 0; b = 0; c = 1; #10;
    a = 0; b = 1; c = 0; #10;
    a = 0; b = 1; c = 1; #10;
    a = 1; b = 0; c = 0; #10;
    a = 1; b = 0; c = 1; #10;
    a = 1; b = 1; c = 0; #10;
    a = 1; b = 1; c = 1; #10;
    $finish;
end

endmodule
