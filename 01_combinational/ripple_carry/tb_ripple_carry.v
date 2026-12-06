`timescale 1ns/1ps
module tb_ripple_carry;
    reg  [3:0] a, b;
    reg  cin;
    wire [3:0] sum;
    wire cout;
	 integer i;

ripple_carry uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

initial begin
$monitor("%b + %b + %b = %b (cout=%b)",a,b,cin,sum,cout);
for (i=0;i<512;i=i+1) begin
{a,b,cin}=i[8:0];
#10;
end
$stop;
end
endmodule
