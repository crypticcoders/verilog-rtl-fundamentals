`timescale 1ns/1ps

module tb_comparator;
reg  [3:0] a;
reg  [3:0] b;
wire gt;
wire eq;
wire lt;
integer i;

comparator uut (.a(a),.b(b),.gt(gt),.eq(eq),.lt(lt));
initial begin
$monitor("a=%2d (%b) b=%2d (%b)  gt=%b, eq=%b, lt=%b", a, a, b, b, gt, eq, lt);

for (i = 0; i < 256; i = i + 1) begin
{a, b} = i[7:0];
#10;
end

$stop;
end
endmodule