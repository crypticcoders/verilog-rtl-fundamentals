`timescale 1ns/1ps
module tb_logic_gates;
reg a,b;
wire y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor;

logic_gates uut(.a(a),.b(b),.y_and(y_and),.y_or(y_or),.y_not(y_not),
.y_nand(y_nand), .y_nor(y_nor), .y_xor(y_xor), .y_xnor(y_xnor));

initial begin
a=0;b=0;#10;
$display("%b %b | %b", a, b, {y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor});		  

a=0;b=1;#10;
$display("%b %b | %b", a,b,{y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor});

a=1;b=0;#10;
$display("%b %b | %b", a,b,{y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor});

a=1;b=1;#10;
$display("%b %b | %b", a,b,{y_and,y_or,y_not,y_nand,y_nor,y_xor,y_xnor});
$stop;
end
endmodule
