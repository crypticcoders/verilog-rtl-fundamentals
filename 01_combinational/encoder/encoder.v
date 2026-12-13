module encoder(input [7:0] in,
output reg [2:0] y,
output reg valid);
integer i;

always @(*) begin
valid=1'b0;
for (i=0;i<8;i=i+1) begin
if (in[i]) begin
y=i[2:0];
valid=1'b1;
end
end
end
endmodule
