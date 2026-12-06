`timescale 1ns/1ps
module tb_full_sub;
reg a,b,c;
wire diff,carry;
integer i;

full_sub uut(.a(a),.b(b),.c(c),.diff(diff),.carry(carry));

initial begin
$monitor("%b | %b %b",{a,b,c},diff,carry);
for (i=0;i<8;i=i+1) begin
{a,b,c}=i;
#10;
end
$stop;
end
endmodule

