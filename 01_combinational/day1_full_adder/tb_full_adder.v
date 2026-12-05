`timescale 1ns/1ps
module tb_full_adder;
reg a,b,c;
wire sum,carry;
integer i;

full_adder uut(.a(a),.b(b),.c(c),.sum(sum),.carry(carry));

initial begin
$monitor("%b %b %b | %b %b",a,b,c,sum,carry);

for(i=0;i<8;i=i+1)begin
{a,b,c}=i;
#10;
end
$stop;
end
endmodule

