`timescale 1ns/1ps
module tb_mux;
reg [15:0] d;
reg [3:0] sel;
wire y;
integer i;
mux uut(.d(d),.sel(sel),.y(y));

initial begin

$monitor("sel=%2d (%b)-- d=%b = y=%b", sel, sel, d, y);
for (i=0;i<16;i=i+1) begin
sel=i[3:0];
d=16'b1 << i;
#10;
d=16'b0;
end
$stop;
end
endmodule


