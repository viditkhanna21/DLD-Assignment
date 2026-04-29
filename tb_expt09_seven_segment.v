module tb_exp9();
reg [3:0] D;
wire a;
wire b;
wire c;
wire d;
wire e;
wire f;
wire g;

bcd_sevensegment_conv uut(D, a, b, c, d, e, f, g);

initial
begin
    $dumpfile("exp9.vcd");
    $dumpvars(0, tb_exp9);
    $display("D a b c d e f g");
    $monitor("%b %b %b %b %b %b %b %b", D, a, b, c, d, e, f, g);
    D = 4'b0000; #10;
    D = 4'b1000; #10;
    D = 4'b0111; #10;
    D = 4'b1001; #10;
    D = 4'b1100; #10;
    $finish;
end

endmodule
