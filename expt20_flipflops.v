module sr_flipflop(clk, s, r, q, qo);
input clk;
input s;
input r;
output q;
output qo;

assign q = ~(~(s & clk) & qo);
assign qo = ~(~(r & clk) & q);

endmodule

module jk_flipflop(j, k, clk, q);
input j;
input k;
input clk;
output reg q;

always @(posedge clk)
begin
    case ({j, k})
        2'b00: q = q;
        2'b01: q = 1'b0;
        2'b10: q = 1'b1;
        2'b11: q = ~q;
    endcase
end

endmodule

module d_flipflop(d, clk, q);
input d;
input clk;
output reg q;

always @(posedge clk)
begin
    if (d == 1'b0)
        q = 1'b0;
    else
        q = 1'b1;
end

endmodule

module t_flipflop(t, rst, clk, q);
input t;
input rst;
input clk;
output reg q;

always @(posedge clk)
begin
    if (!rst)
        q = 1'b0;
    else if (t == 1'b1)
        q = ~q;
end

endmodule

module master_slave_ff(clk, rst, d, master, q);
input clk;
input rst;
input d;
output reg master;
output reg q;

always @(posedge clk or negedge rst)
begin
    if (!rst)
        master <= 1'b0;
    else
        master <= d;
end

always @(negedge clk or negedge rst)
begin
    if (!rst)
        q <= 1'b0;
    else
        q <= master;
end

endmodule

module d_latch(d, en, q);
input d;
input en;
output reg q;

always @(d or en)
begin
    if (en == 1'b1)
        q = d;
end

endmodule
