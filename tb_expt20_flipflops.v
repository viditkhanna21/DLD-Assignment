module tb_sr_flipflop();
reg clk;
reg s;
reg r;
wire q;
wire qo;

sr_flipflop uut(clk, s, r, q, qo);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    $dumpfile("exp20_srff.vcd");
    $dumpvars(0, tb_sr_flipflop);
    $display("sr flipflop");
    $monitor("time=%0t clk=%b s=%b r=%b q=%b qo=%b", $time, clk, s, r, q, qo);
    s = 0; r = 0; #10;
    s = 0; r = 1; #10;
    s = 1; r = 0; #10;
    s = 1; r = 1; #10;
    s = 0; r = 0; #10;
    s = 0; r = 1; #10;
    s = 1; r = 0; #10;
    $finish;
end

endmodule

module tb_jk_flipflop();
reg clk;
reg j;
reg k;
wire q;

jk_flipflop uut(j, k, clk, q);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    $dumpfile("exp20_jkff.vcd");
    $dumpvars(0, tb_jk_flipflop);
    $display("jk flipflop");
    $monitor("time=%0t clk=%b j=%b k=%b q=%b", $time, clk, j, k, q);
    j = 0; k = 0; #10;
    j = 0; k = 1; #10;
    j = 1; k = 0; #10;
    j = 1; k = 1; #10;
    j = 0; k = 0; #10;
    $finish;
end

endmodule

module tb_d_flipflop();
reg clk;
reg d;
wire q;

d_flipflop uut(d, clk, q);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    $dumpfile("exp20_dff.vcd");
    $dumpvars(0, tb_d_flipflop);
    $display("d flipflop");
    $monitor("time=%0t clk=%b d=%b q=%b", $time, clk, d, q);
    d = 0; #10;
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;
    d = 1; #10;
    d = 0; #10;
    $finish;
end

endmodule

module tb_t_flipflop();
reg clk;
reg t;
reg rst;
wire q;

t_flipflop uut(t, rst, clk, q);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    $dumpfile("exp20_tff.vcd");
    $dumpvars(0, tb_t_flipflop);
    $display("t flipflop");
    $monitor("time=%0t clk=%b rst=%b t=%b q=%b", $time, clk, rst, t, q);
    rst = 0; #7;
    rst = 1; t = 0; #10;
    t = 1; #10;
    t = 1; #10;
    rst = 0; t = 0; #10;
    rst = 1; t = 1; #10;
    t = 0; #10;
    $finish;
end

endmodule

module tb_master_slave_ff();
reg clk;
reg rst;
reg d;
wire master;
wire q;

master_slave_ff uut(clk, rst, d, master, q);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    $dumpfile("exp20_msff.vcd");
    $dumpvars(0, tb_master_slave_ff);
    $display("master slave flipflop");
    $monitor("time=%0t clk=%b rst=%b d=%b master=%b q=%b", $time, clk, rst, d, master, q);
    d = 1; rst = 1; #10;
    d = 1; rst = 0; #5;
    d = 1; rst = 1; #10;
    d = 0; rst = 1; #10;
    d = 1; rst = 1; #10;
    d = 0; rst = 1; #10;
    d = 1; rst = 1; #10;
    $finish;
end

endmodule

module tb_d_latch();
reg d;
reg en;
wire q;

d_latch uut(d, en, q);

initial
begin
    $dumpfile("exp20_dlatch.vcd");
    $dumpvars(0, tb_d_latch);
    $display("d latch");
    $monitor("time=%0t d=%b en=%b q=%b", $time, d, en, q);
    d = 0; en = 0; #5;
    d = 1; en = 1; #10;
    d = 0; #5;
    d = 1; #5;
    en = 0; d = 0; #5;
    d = 1; #5;
    en = 1; d = 0; #5;
    d = 1; #5;
    $finish;
end

endmodule
