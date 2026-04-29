module tb_exp18();
reg s;
reg r;
wire q;
wire qo;

srlatch_nor uut(s, r, q, qo);

initial
begin
    $dumpfile("exp18.vcd");
    $dumpvars(0, tb_exp18);
    $display("s r q qo");
    $monitor("%b %b %b %b", s, r, q, qo);
    s = 0; r = 0; #10;
    s = 0; r = 1; #10;
    s = 1; r = 0; #10;
    s = 1; r = 1; #10;
    $finish;
end

endmodule
