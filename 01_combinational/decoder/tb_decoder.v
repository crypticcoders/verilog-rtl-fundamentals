`timescale 1ns/1ps

module tb_decoder;
reg [2:0]in;
reg en;
wire [7:0] y;
integer i;
decoder uut(.in(in),.en(en),.y(y));
initial begin
$monitor("%2d (%b) = %b",in,in,y);
for (i=0;i<16;i=i+1) begin
{in,en}=i[3:0];
#10;

end
$stop;
end
endmodule

