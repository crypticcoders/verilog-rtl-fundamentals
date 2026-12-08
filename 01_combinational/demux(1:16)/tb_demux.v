`timescale 1ns/1ps

module tb_demux;
reg  din;
reg  [3:0] sel;
wire [15:0] y;
integer i;

demux uut (.din(din),.sel(sel),.y(y));

initial begin
$monitor("sel=%2d (%b) din=%b = y=%b", sel, sel, din, y);
for (i = 0; i < 32; i = i + 1) begin
{din, sel} = i[4:0];
#10;
end
$stop;
end
endmodule