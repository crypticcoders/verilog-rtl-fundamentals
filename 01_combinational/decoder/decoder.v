module decoder(input [2:0] in,input en,output reg [7:0] y);

always @(*) begin
y=8'b0;
if (en) begin
y[in]=1'b1;
end
end
endmodule
 